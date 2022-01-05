enum ATMStates {
  EmptyWaiting,
  HasNoCardAuth,
  InsertCard,
  EjectCardAndReset,
  MainMenu
}
enum ATMActions { Wait, InsertCard, RightPIN, CancelAuthReturnCard }

void main() {
  var fsm = FSM<ATMStates, ATMActions>(
      clk: clk, idleOnNoAction: true); // support priority mode or unique mode

  // add an output bit to the FSM that signals an "error" transition
  // this is when illegal transition is requested
  Logic mca_bit;
  mca_bit <= fsm.error;

  // 0-bits hot implies stay in current state
  //   maybe this should be a switch (idle on no action)

  Transition(ATMStates.EmptyWaiting, action: ATMActions.Wait)
      .transition(ATMStates.EmptyWaiting, action: ATMActions.InsertCard)
      .transition(ATMStates.HasNoCardAuth);
  Transition(ATMStates.HasNoCardAuth,
          action: ATMActions.RightPIN,
          priority: 2) // worry about duplicate priorities
      .transition(ATMStates.MainMenu);
  Transition(ATMStates.HasNoCardAuth, action: ATMActions.CancelAuthReturnCard)
      .transition(ATMStates.EjectCardAndReset);

  State(ATMStates.EmptyWaiting, assignments: []);

  Logic x;
  //....
  x <= a & b | c;
  Action(ATMActions.Wait, signal: x);
  // confirm that all "valid" actions, only 1-hot
}
