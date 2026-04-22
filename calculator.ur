fun parseFloat (s : string) : option float =
    read s

fun calculate (aVal : string) (bVal : string) (opVal : string) : string * option string =
    case (parseFloat aVal, parseFloat bVal) of
        (Some x, Some y) =>
            (case opVal of
                 "Add" =>
                     let
                         val result = x + y
                         val expr = show x ^ " + " ^ show y ^ " = " ^ show result
                     in
                         ("Result: " ^ show result, Some expr)
                     end
               | "Subtract" =>
                     let
                         val result = x - y
                         val expr = show x ^ " - " ^ show y ^ " = " ^ show result
                     in
                         ("Result: " ^ show result, Some expr)
                     end
               | "Multiply" =>
                     let
                         val result = x * y
                         val expr = show x ^ " * " ^ show y ^ " = " ^ show result
                     in
                         ("Result: " ^ show result, Some expr)
                     end
               | "Divide" =>
                     if y = 0.0 then
                         ("Error: division by zero is not allowed.", None)
                     else
                         let
                             val result = x / y
                             val expr = show x ^ " / " ^ show y ^ " = " ^ show result
                         in
                             ("Result: " ^ show result, Some expr)
                         end
               | _ =>
                     ("Error: invalid operation.", None))
      | _ =>
            ("Error: please enter valid numbers.", None)

fun historyRow (entry : string) : xbody =
    if entry = "" then
        <xml></xml>
    else
        <xml>
          <div style="padding:10px 0; border-bottom:1px solid #e5e7eb;">
            {[entry]}
          </div>
        </xml>

fun allEmpty (a : string) (b : string) (c : string) (d : string) (e : string) : bool =
    a = "" && b = "" && c = "" && d = "" && e = ""

fun main () : transaction page =
    a <- source "";
    b <- source "";
    op <- source "Add";
    result <- source "";
    tabName <- source "calculator";

    h1 <- source "";
    h2 <- source "";
    h3 <- source "";
    h4 <- source "";
    h5 <- source "";

    return <xml>
      <head>
        <title>Ur/Web Calculator</title>
      </head>

      <body style="margin:0; background:#f3f4f6; color:#111827; font-family:sans-serif;">
        <div style="background:#111827; padding:16px;">
          <div style="max-width:700px; margin:0 auto;">
            <button value="Calculator"
                    style="width:120px; padding:12px; font-size:15px; background:#2563eb; color:#ffffff; border:0; border-radius:8px; margin-right:10px;"
                    onclick={fn _ => set tabName "calculator"} />
            <button value="History"
                    style="width:120px; padding:12px; font-size:15px; background:#374151; color:#ffffff; border:0; border-radius:8px;"
                    onclick={fn _ => set tabName "history"} />
          </div>
        </div>

        <div style="max-width:700px; margin:40px auto; padding:16px;">
          <dyn signal={currentTab <- signal tabName;
                       return
                         (case currentTab of
                              "calculator" =>
                                <xml>
                                  <div style="background:#ffffff; border:1px solid #d1d5db; border-radius:12px; padding:24px;">
                                    <div style="font-size:28px; font-weight:bold; margin-bottom:8px;">
                                      Calculator
                                    </div>

                                    <div style="font-size:14px; color:#6b7280; margin-bottom:20px;">
                                      Enter two numbers and choose an operation.
                                    </div>

                                    <div style="margin-bottom:16px;">
                                      <div style="font-size:14px; font-weight:bold; margin-bottom:8px;">First Number</div>
                                      <ctextbox source={a}
                                                style="width:100%; padding:12px; font-size:16px; border:1px solid #d1d5db; border-radius:8px; box-sizing:border-box;" />
                                    </div>

                                    <div style="margin-bottom:16px;">
                                      <div style="font-size:14px; font-weight:bold; margin-bottom:8px;">Second Number</div>
                                      <ctextbox source={b}
                                                style="width:100%; padding:12px; font-size:16px; border:1px solid #d1d5db; border-radius:8px; box-sizing:border-box;" />
                                    </div>

                                    <div style="margin-bottom:20px;">
                                      <div style="font-size:14px; font-weight:bold; margin-bottom:8px;">Operation</div>
                                      <cselect source={op}
                                               style="width:100%; padding:12px; font-size:16px; border:1px solid #d1d5db; border-radius:8px; background:#ffffff; box-sizing:border-box;">
                                        <coption>Add</coption>
                                        <coption>Subtract</coption>
                                        <coption>Multiply</coption>
                                        <coption>Divide</coption>
                                      </cselect>
                                    </div>

                                    <button value="Calculate"
                                            style="width:100%; padding:13px; font-size:16px; background:#2563eb; color:#ffffff; border:0; border-radius:8px;"
                                            onclick={fn _ =>
                                              aVal <- get a;
                                              bVal <- get b;
                                              opVal <- get op;

                                              case calculate aVal bVal opVal of
                                                  (msg, Some entry) =>
                                                    set result msg;
                                                    old1 <- get h1;
                                                    old2 <- get h2;
                                                    old3 <- get h3;
                                                    old4 <- get h4;
                                                    set h5 old4;
                                                    set h4 old3;
                                                    set h3 old2;
                                                    set h2 old1;
                                                    set h1 entry
                                                | (msg, None) =>
                                                    set result msg} />

                                    <div style="margin-top:18px; padding:14px; background:#eff6ff; color:#1e3a8a; border-radius:8px; min-height:22px;">
                                      <dyn signal={msg <- signal result;
                                                   return <xml>{[msg]}</xml>} />
                                    </div>
                                  </div>
                                </xml>
                            | "history" =>
                                <xml>
                                  <div style="background:#ffffff; border:1px solid #d1d5db; border-radius:12px; padding:24px;">
                                    <div style="font-size:28px; font-weight:bold; margin-bottom:8px;">
                                      Calculation History
                                    </div>

                                    <div style="font-size:14px; color:#6b7280; margin-bottom:20px;">
                                      Your latest calculations are shown below.
                                    </div>

                                    <button value="Clear History"
                                            style="width:100%; padding:12px; font-size:15px; background:#dc2626; color:#ffffff; border:0; border-radius:8px; margin-bottom:16px;"
                                            onclick={fn _ =>
                                              set h1 "";
                                              set h2 "";
                                              set h3 "";
                                              set h4 "";
                                              set h5 "";
                                              set result "History cleared."} />

                                    <div style="border:1px solid #e5e7eb; border-radius:8px; padding:12px; background:#fafafa;">
                                      <dyn signal={v1 <- signal h1;
                                                   v2 <- signal h2;
                                                   v3 <- signal h3;
                                                   v4 <- signal h4;
                                                   v5 <- signal h5;
                                                   return
                                                     (if allEmpty v1 v2 v3 v4 v5 then
                                                          <xml>
                                                            <div style="color:#6b7280;">No calculations yet.</div>
                                                          </xml>
                                                      else
                                                          <xml>
                                                            {historyRow v1}
                                                            {historyRow v2}
                                                            {historyRow v3}
                                                            {historyRow v4}
                                                            {historyRow v5}
                                                          </xml>)} />
                                    </div>
                                  </div>
                                </xml>
                            | _ =>
                                <xml><div>Invalid tab</div></xml>)} />
        </div>
      </body>
    </xml>
