# DOMAIN_DECISIONS_WEB_MAIL_CLIENT

identity: `web_mail_client::DOMAIN_DECISIONS_WEB_MAIL_CLIENT` · ledger `web_mail_client::DOMAIN_LEDGER_WEB_MAIL_CLIENT`

Each entry records one answer item of the projected ledger. `change_request/package_to_ledger.py` writes
it from the accepted specification package. `designer_said` names the package blocks and the
CR answers they trace to.

```yaml
- question: P-1
  cr: 0
  answer_digest: 20e25280ea20c91b9ce02286276b338a26481d141f5620c242ed4e4725a5914b
  designer_said: profile.domain: confirmed in the package, from the CR scope.owner
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 0
  answer_digest: 2b1eafb07acdba3bd6fba0be2993b3783975e074e01b2e05d5dc1179e68d8f5a
  designer_said: profile.problem: confirmed in the package, from the CR scope.later, purpose.summary, purpose.reach_mailbox, purpose.govern_every_request, purpose.same_as_before, send_notice/input.start, send_notice/reference, scope.open
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 01ef66ba7036de889bde81b49f4c86f408062adc351ed38c07e20d260c97d654
  designer_said: workflow.list_inbox: confirmed in the package, from the CR policy.secrets_file, list_inbox/input.start, policy.check_order, list_inbox/page, list_inbox/step.ask, list_inbox/rule.permission, list_inbox/rule.valid_page, list_inbox/end.no_such_page, list_inbox/end.listed, list_inbox/end.password_refused, list_inbox/end.no_answer, event.inbox_listed, workflow.list_inbox, list_inbox/input.prepare
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 94bc737b338c71f26552f229aa41074e4d9cb95710a1d439d4781a0c7e1c1ff1
  designer_said: workflow.open_message: confirmed in the package, from the CR open_message/input.start, policy.check_order, open_message/step.ask, open_message/rule.permission, open_message/rule.valid_message_id, open_message/end.no_such_message, open_message/end.opened, open_message/end.password_refused, open_message/end.no_answer, event.message_opened, workflow.open_message, open_message/message
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: cb0c424efdb01b56b94868cafcb4e6ad44bdd7f2d210341160b01f755b3c76c6
  designer_said: workflow.mark_message: confirmed in the package, from the CR mark_message/input.start, mark_message/step.ask, policy.check_order, mark_message/rule.permission, mark_message/rule.valid_message_id, mark_message/rule.valid_mark, mark_message/end.marked, mark_message/end.no_change, mark_message/end.not_marked, mark_message/end.outcome_unknown, event.message_marked, workflow.mark_message, mark_message/message, mark_message/mark
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 95b08f15c61f9a9416ffaeee6a458527218575a49904723629bfb732116bdb03
  designer_said: workflow.send_message: confirmed in the package, from the CR send_message/input.start, send_message/subject, send_message/text, send_message/step.send, policy.check_order, send_message/rule.permission, send_message/rule.has_address, send_message/end.sent, send_message/end.not_sent, send_message/end.outcome_unknown, event.message_sent, workflow.send_message, send_message/to
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: bc2aa942d39fc1a9b31463c83875c671cda0b08528be9c8ec4f9d03d0861e4cb
  designer_said: workflow.send_notice: confirmed in the package, from the CR send_notice/input.start, send_notice/reference, send_notice/step.ask_address, send_notice/step.send, send_notice/end.no_address, send_notice/end.notice_sent, send_notice/end.not_sent, send_notice/end.uncertain, send_notice/step.reply, send_notice/rule.permission, setting.notice_subject, send_notice/subject, setting.notice_text, send_notice/text, workflow.send_notice, event.notice_sent, scope.address_service, purpose.summary, policy.check_order, policy.keeps_no_notice, privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 74ca8d4a6cd3ced5643b6ea9a0172cc1543c4721d3c0d4bcfc8af61b7940f29b
  designer_said: workflow.list_inbox (decision), workflow.open_message (decision), workflow.mark_message (decision), workflow.send_message (decision), workflow.send_notice (decision): confirmed in the package, from the CR mark_message/input.start, mark_message/step.ask, policy.check_order, mark_message/rule.permission, mark_message/rule.valid_message_id, mark_message/rule.valid_mark, mark_message/end.marked, mark_message/end.no_change, mark_message/end.not_marked, mark_message/end.outcome_unknown, event.message_marked, workflow.mark_message, mark_message/message, mark_message/mark; open_message/input.start, policy.check_order, open_message/step.ask, open_message/rule.permission, open_message/rule.valid_message_id, open_message/end.no_such_message, open_message/end.opened, open_message/end.password_refused, open_message/end.no_answer, event.message_opened, workflow.open_message, open_message/message; policy.secrets_file, list_inbox/input.start, policy.check_order, list_inbox/page, list_inbox/step.ask, list_inbox/rule.permission, list_inbox/rule.valid_page, list_inbox/end.no_such_page, list_inbox/end.listed, list_inbox/end.password_refused, list_inbox/end.no_answer, event.inbox_listed, workflow.list_inbox, list_inbox/input.prepare; send_message/input.start, send_message/subject, send_message/text, send_message/step.send, policy.check_order, send_message/rule.permission, send_message/rule.has_address, send_message/end.sent, send_message/end.not_sent, send_message/end.outcome_unknown, event.message_sent, workflow.send_message, send_message/to; send_notice/input.start, send_notice/reference, send_notice/step.ask_address, send_notice/step.send, send_notice/end.no_address, send_notice/end.notice_sent, send_notice/end.not_sent, send_notice/end.uncertain, send_notice/step.reply, send_notice/rule.permission, setting.notice_subject, send_notice/subject, setting.notice_text, send_notice/text, workflow.send_notice, event.notice_sent, scope.address_service, purpose.summary, policy.check_order, policy.keeps_no_notice, privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 210f6731ddcb0e5a830d3914062de01e56d418f24b0ada45e1302324547d5119
  designer_said: profile.platform_support: confirmed in the package, from the CR policy.secrets_file, privacy.debug_log
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 6d3e54a437d0b32d038e208fea4453e6a1e4c41cdd38f32bd4c30fa80186cf49
  designer_said: profile.platform_support: confirmed in the package, from the CR policy.secrets_file, privacy.debug_log
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 2eb5c5af8377438f8e2a5e09a2937e1132c7a5c75f15ca966c01eb5dc43ed1cc
  designer_said: profile.platform_support (decision): confirmed in the package, from the CR policy.secrets_file, privacy.debug_log
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-1
  cr: 0
  answer_digest: c9ec73aed8827baadb243c6f75aace624e0d17a8af1f5234be03a18e6d5ce9a8
  designer_said: profile.owner: confirmed in the package, from the CR scope.owner
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 0
  answer_digest: 557be5bb27f84d03ac910faf6577730d0410cc6c920023ff0698bbc1adc0d45f
  designer_said: profile.authority: confirmed in the package, from the CR scope.authority
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-3
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 797649cc2394c9b415dbe45a44acb968dd23ea626a76101ff631e7c217b508f9
  designer_said: actor.mailbox_owner: confirmed in the package, from the CR actor.mailbox_owner, list_inbox/rule.permission
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: ad1272c258e9897a94ccb8b62de668f3c50a8c48547ef403ebdba15c1159c74a
  designer_said: actor.web_contacts: confirmed in the package, from the CR actor.web_contacts, policy.notice_service, policy.asks_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 488ebd616e57d53cd6fdb5fd8cd33d156d86ceeb882a477802819d47788034e4
  designer_said: actor.mailbox_owner (decision), actor.web_contacts (decision): confirmed in the package, from the CR actor.mailbox_owner, list_inbox/rule.permission; actor.web_contacts, policy.notice_service, policy.asks_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 63e479d2e52eb8cabbb724ceff43f0b8e5337543a5aa157b0eb6d9a6e9e3e8a4
  designer_said: workflow.list_inbox: confirmed in the package, from the CR policy.secrets_file, list_inbox/input.start, policy.check_order, list_inbox/page, list_inbox/step.ask, list_inbox/rule.permission, list_inbox/rule.valid_page, list_inbox/end.no_such_page, list_inbox/end.listed, list_inbox/end.password_refused, list_inbox/end.no_answer, event.inbox_listed, workflow.list_inbox, list_inbox/input.prepare
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 97adbd79fca06f6f3c57909ba88a27956986d67645b81b7a08b081e110d31ec2
  designer_said: workflow.open_message: confirmed in the package, from the CR open_message/input.start, policy.check_order, open_message/step.ask, open_message/rule.permission, open_message/rule.valid_message_id, open_message/end.no_such_message, open_message/end.opened, open_message/end.password_refused, open_message/end.no_answer, event.message_opened, workflow.open_message, open_message/message
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 00e48b23b910cbe5c58952de7beb43082905bfefb2ab964650a199f55bf2fa3a
  designer_said: workflow.mark_message: confirmed in the package, from the CR mark_message/input.start, mark_message/step.ask, policy.check_order, mark_message/rule.permission, mark_message/rule.valid_message_id, mark_message/rule.valid_mark, mark_message/end.marked, mark_message/end.no_change, mark_message/end.not_marked, mark_message/end.outcome_unknown, event.message_marked, workflow.mark_message, mark_message/message, mark_message/mark
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 0a4bbc94511cdba9e7b978b9691c4eb15eb50bbfea520e5edb66b3a5279630ec
  designer_said: workflow.send_message: confirmed in the package, from the CR send_message/input.start, send_message/subject, send_message/text, send_message/step.send, policy.check_order, send_message/rule.permission, send_message/rule.has_address, send_message/end.sent, send_message/end.not_sent, send_message/end.outcome_unknown, event.message_sent, workflow.send_message, send_message/to
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 05407d36e5b72ad8d35392135aff4cf0a29f8296e3328c25d51874bcbd6c12cd
  designer_said: workflow.send_notice: confirmed in the package, from the CR send_notice/input.start, send_notice/reference, send_notice/step.ask_address, send_notice/step.send, send_notice/end.no_address, send_notice/end.notice_sent, send_notice/end.not_sent, send_notice/end.uncertain, send_notice/step.reply, send_notice/rule.permission, setting.notice_subject, send_notice/subject, setting.notice_text, send_notice/text, workflow.send_notice, event.notice_sent, scope.address_service, purpose.summary, policy.check_order, policy.keeps_no_notice, privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 9d80d937a2d0f02d3ccea6f4fd2e756e03a8038e86fcbf7ad284631dd0337dda
  designer_said: workflow.list_inbox (decision), workflow.open_message (decision), workflow.mark_message (decision), workflow.send_message (decision), workflow.send_notice (decision): confirmed in the package, from the CR mark_message/input.start, mark_message/step.ask, policy.check_order, mark_message/rule.permission, mark_message/rule.valid_message_id, mark_message/rule.valid_mark, mark_message/end.marked, mark_message/end.no_change, mark_message/end.not_marked, mark_message/end.outcome_unknown, event.message_marked, workflow.mark_message, mark_message/message, mark_message/mark; open_message/input.start, policy.check_order, open_message/step.ask, open_message/rule.permission, open_message/rule.valid_message_id, open_message/end.no_such_message, open_message/end.opened, open_message/end.password_refused, open_message/end.no_answer, event.message_opened, workflow.open_message, open_message/message; policy.secrets_file, list_inbox/input.start, policy.check_order, list_inbox/page, list_inbox/step.ask, list_inbox/rule.permission, list_inbox/rule.valid_page, list_inbox/end.no_such_page, list_inbox/end.listed, list_inbox/end.password_refused, list_inbox/end.no_answer, event.inbox_listed, workflow.list_inbox, list_inbox/input.prepare; send_message/input.start, send_message/subject, send_message/text, send_message/step.send, policy.check_order, send_message/rule.permission, send_message/rule.has_address, send_message/end.sent, send_message/end.not_sent, send_message/end.outcome_unknown, event.message_sent, workflow.send_message, send_message/to; send_notice/input.start, send_notice/reference, send_notice/step.ask_address, send_notice/step.send, send_notice/end.no_address, send_notice/end.notice_sent, send_notice/end.not_sent, send_notice/end.uncertain, send_notice/step.reply, send_notice/rule.permission, setting.notice_subject, send_notice/subject, setting.notice_text, send_notice/text, workflow.send_notice, event.notice_sent, scope.address_service, purpose.summary, policy.check_order, policy.keeps_no_notice, privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: f2db2110c57724e84f2090c84e184e6a39858b22eaecbee32e9348e1907a9f72
  designer_said: workflow.list_inbox: confirmed in the package, from the CR policy.secrets_file, list_inbox/input.start, policy.check_order, list_inbox/page, list_inbox/step.ask, list_inbox/rule.permission, list_inbox/rule.valid_page, list_inbox/end.no_such_page, list_inbox/end.listed, list_inbox/end.password_refused, list_inbox/end.no_answer, event.inbox_listed, workflow.list_inbox, list_inbox/input.prepare
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 836a64c01d74460d09ebb2f4a91c5d6f44d7b66c2390aba9ccce91c229efebd1
  designer_said: workflow.open_message: confirmed in the package, from the CR open_message/input.start, policy.check_order, open_message/step.ask, open_message/rule.permission, open_message/rule.valid_message_id, open_message/end.no_such_message, open_message/end.opened, open_message/end.password_refused, open_message/end.no_answer, event.message_opened, workflow.open_message, open_message/message
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 3518b1593461b62f4321c70975945582ce85ba3591bffc28cbbb78552c85dcf7
  designer_said: workflow.mark_message: confirmed in the package, from the CR mark_message/input.start, mark_message/step.ask, policy.check_order, mark_message/rule.permission, mark_message/rule.valid_message_id, mark_message/rule.valid_mark, mark_message/end.marked, mark_message/end.no_change, mark_message/end.not_marked, mark_message/end.outcome_unknown, event.message_marked, workflow.mark_message, mark_message/message, mark_message/mark
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 84282cb8e54f9540ca2cea9ab726e733502ccad7af30eda5700094414f595b9c
  designer_said: workflow.send_message: confirmed in the package, from the CR send_message/input.start, send_message/subject, send_message/text, send_message/step.send, policy.check_order, send_message/rule.permission, send_message/rule.has_address, send_message/end.sent, send_message/end.not_sent, send_message/end.outcome_unknown, event.message_sent, workflow.send_message, send_message/to
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 517d75c9ed1c05fef0dfe1f3a9f76897ab4ff5d4dee490500d28e1fbe97ef54a
  designer_said: workflow.send_notice: confirmed in the package, from the CR send_notice/input.start, send_notice/reference, send_notice/step.ask_address, send_notice/step.send, send_notice/end.no_address, send_notice/end.notice_sent, send_notice/end.not_sent, send_notice/end.uncertain, send_notice/step.reply, send_notice/rule.permission, setting.notice_subject, send_notice/subject, setting.notice_text, send_notice/text, workflow.send_notice, event.notice_sent, scope.address_service, purpose.summary, policy.check_order, policy.keeps_no_notice, privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 967a81cc75ccc68b51fa1dc40f452cc677de06ee34b94d636a9ae7ffbf30501f
  designer_said: workflow.list_inbox (decision), workflow.open_message (decision), workflow.mark_message (decision), workflow.send_message (decision), workflow.send_notice (decision): confirmed in the package, from the CR mark_message/input.start, mark_message/step.ask, policy.check_order, mark_message/rule.permission, mark_message/rule.valid_message_id, mark_message/rule.valid_mark, mark_message/end.marked, mark_message/end.no_change, mark_message/end.not_marked, mark_message/end.outcome_unknown, event.message_marked, workflow.mark_message, mark_message/message, mark_message/mark; open_message/input.start, policy.check_order, open_message/step.ask, open_message/rule.permission, open_message/rule.valid_message_id, open_message/end.no_such_message, open_message/end.opened, open_message/end.password_refused, open_message/end.no_answer, event.message_opened, workflow.open_message, open_message/message; policy.secrets_file, list_inbox/input.start, policy.check_order, list_inbox/page, list_inbox/step.ask, list_inbox/rule.permission, list_inbox/rule.valid_page, list_inbox/end.no_such_page, list_inbox/end.listed, list_inbox/end.password_refused, list_inbox/end.no_answer, event.inbox_listed, workflow.list_inbox, list_inbox/input.prepare; send_message/input.start, send_message/subject, send_message/text, send_message/step.send, policy.check_order, send_message/rule.permission, send_message/rule.has_address, send_message/end.sent, send_message/end.not_sent, send_message/end.outcome_unknown, event.message_sent, workflow.send_message, send_message/to; send_notice/input.start, send_notice/reference, send_notice/step.ask_address, send_notice/step.send, send_notice/end.no_address, send_notice/end.notice_sent, send_notice/end.not_sent, send_notice/end.uncertain, send_notice/step.reply, send_notice/rule.permission, setting.notice_subject, send_notice/subject, setting.notice_text, send_notice/text, workflow.send_notice, event.notice_sent, scope.address_service, purpose.summary, policy.check_order, policy.keeps_no_notice, privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 0
  answer_digest: ecae79bc216d5b285ff5d28116a08630186b41c95939714595fb9e119059e9d4
  designer_said: profile.federations: confirmed in the package, from the CR scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 0
  answer_digest: 202509074bb10dde61f790efccde4410f18ac31a2b987dcd42f61006d4cd9188
  designer_said: profile.federations: confirmed in the package, from the CR scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 1b82dd5f0f38ab3fa98df372a113a037b12a94e55f917ab3e175c59f8247c7da
  designer_said: workflow.list_inbox: confirmed in the package, from the CR policy.secrets_file, list_inbox/input.start, policy.check_order, list_inbox/page, list_inbox/step.ask, list_inbox/rule.permission, list_inbox/rule.valid_page, list_inbox/end.no_such_page, list_inbox/end.listed, list_inbox/end.password_refused, list_inbox/end.no_answer, event.inbox_listed, workflow.list_inbox, list_inbox/input.prepare
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: acbd038d7ed8e8942c018fa8d3ab49ebc052cfcefd677129d7a049bf59b34e3f
  designer_said: workflow.open_message: confirmed in the package, from the CR open_message/input.start, policy.check_order, open_message/step.ask, open_message/rule.permission, open_message/rule.valid_message_id, open_message/end.no_such_message, open_message/end.opened, open_message/end.password_refused, open_message/end.no_answer, event.message_opened, workflow.open_message, open_message/message
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 82698e9fab0b4c5c8be975748b957aba2e2039ad814da4fcfbaa78e09dda5c2c
  designer_said: workflow.mark_message: confirmed in the package, from the CR mark_message/input.start, mark_message/step.ask, policy.check_order, mark_message/rule.permission, mark_message/rule.valid_message_id, mark_message/rule.valid_mark, mark_message/end.marked, mark_message/end.no_change, mark_message/end.not_marked, mark_message/end.outcome_unknown, event.message_marked, workflow.mark_message, mark_message/message, mark_message/mark
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: d98773e5cfd3ec81f3a1074066ca3bf71e73c1f34087f838473ad1dd95ede9c0
  designer_said: workflow.send_message: confirmed in the package, from the CR send_message/input.start, send_message/subject, send_message/text, send_message/step.send, policy.check_order, send_message/rule.permission, send_message/rule.has_address, send_message/end.sent, send_message/end.not_sent, send_message/end.outcome_unknown, event.message_sent, workflow.send_message, send_message/to
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: b7b31c82f66cf3aad2856daa0f75910ebb9cb5bbea3de8bfef17e14fd3f6e7d6
  designer_said: workflow.send_notice: confirmed in the package, from the CR send_notice/input.start, send_notice/reference, send_notice/step.ask_address, send_notice/step.send, send_notice/end.no_address, send_notice/end.notice_sent, send_notice/end.not_sent, send_notice/end.uncertain, send_notice/step.reply, send_notice/rule.permission, setting.notice_subject, send_notice/subject, setting.notice_text, send_notice/text, workflow.send_notice, event.notice_sent, scope.address_service, purpose.summary, policy.check_order, policy.keeps_no_notice, privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 27752abec476329705e6d01e3c395fdda14957e7f71f84a90add4f6aef1e69e2
  designer_said: workflow.list_inbox (decision), workflow.open_message (decision), workflow.mark_message (decision), workflow.send_message (decision), workflow.send_notice (decision): confirmed in the package, from the CR mark_message/input.start, mark_message/step.ask, policy.check_order, mark_message/rule.permission, mark_message/rule.valid_message_id, mark_message/rule.valid_mark, mark_message/end.marked, mark_message/end.no_change, mark_message/end.not_marked, mark_message/end.outcome_unknown, event.message_marked, workflow.mark_message, mark_message/message, mark_message/mark; open_message/input.start, policy.check_order, open_message/step.ask, open_message/rule.permission, open_message/rule.valid_message_id, open_message/end.no_such_message, open_message/end.opened, open_message/end.password_refused, open_message/end.no_answer, event.message_opened, workflow.open_message, open_message/message; policy.secrets_file, list_inbox/input.start, policy.check_order, list_inbox/page, list_inbox/step.ask, list_inbox/rule.permission, list_inbox/rule.valid_page, list_inbox/end.no_such_page, list_inbox/end.listed, list_inbox/end.password_refused, list_inbox/end.no_answer, event.inbox_listed, workflow.list_inbox, list_inbox/input.prepare; send_message/input.start, send_message/subject, send_message/text, send_message/step.send, policy.check_order, send_message/rule.permission, send_message/rule.has_address, send_message/end.sent, send_message/end.not_sent, send_message/end.outcome_unknown, event.message_sent, workflow.send_message, send_message/to; send_notice/input.start, send_notice/reference, send_notice/step.ask_address, send_notice/step.send, send_notice/end.no_address, send_notice/end.notice_sent, send_notice/end.not_sent, send_notice/end.uncertain, send_notice/step.reply, send_notice/rule.permission, setting.notice_subject, send_notice/subject, setting.notice_text, send_notice/text, workflow.send_notice, event.notice_sent, scope.address_service, purpose.summary, policy.check_order, policy.keeps_no_notice, privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 8fa5d4918df0eee8a1dbf4ee3a7b3b93d92ec5ddb5c66a12970cfa84abaaa9df
  designer_said: list_inbox/rule.valid_page: confirmed in the package, from the CR list_inbox/page, list_inbox/rule.valid_page, list_inbox/input.prepare
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: e5e30ec4530bfe1ce284ae75bc6318b0d7feca04e7ce21c0a99d680571d6101b
  designer_said: open_message/rule.valid_message_id: confirmed in the package, from the CR open_message/message, open_message/rule.valid_message_id
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: c1ef1145f13c0be7f50a1fce1936ec65524576df92cb89d73c24475118866c04
  designer_said: mark_message/rule.valid_message_id: confirmed in the package, from the CR mark_message/message, mark_message/rule.valid_message_id
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: acced4fabdc7854189fdcc1a53be2515ee9ceafaaff04091c3befb1f9ab5ee38
  designer_said: mark_message/rule.valid_mark: confirmed in the package, from the CR mark_message/mark, mark_message/rule.valid_mark
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 09e059c6f4adb13b5b757a37fc99e952fa8584b650374344f6eaa9b531a0a690
  designer_said: send_message/rule.has_address: confirmed in the package, from the CR send_message/to, send_message/rule.has_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 215795f22cbe77674cdad08f2ce60783ce01c5dc9e495cc98d30b9d905cee660
  designer_said: list_inbox/rule.valid_page (decision), open_message/rule.valid_message_id (accepted default), mark_message/rule.valid_message_id (accepted default), mark_message/rule.valid_mark (decision), send_message/rule.has_address (decision): confirmed in the package, from the CR list_inbox/page, list_inbox/rule.valid_page, list_inbox/input.prepare; mark_message/mark, mark_message/rule.valid_mark; mark_message/message, mark_message/rule.valid_message_id; open_message/message, open_message/rule.valid_message_id; send_message/to, send_message/rule.has_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-3
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 0f6d2c92edf518a43c571234816b5632cf65796b203a4eb6cc4141e09815531a
  designer_said: event.inbox_listed: confirmed in the package, from the CR event.inbox_listed, purpose.same_as_before
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: e2525ab5878ed8df599431fa807ee3e5fe798d76b6a4950b023cfb7d19970676
  designer_said: event.message_opened: confirmed in the package, from the CR event.message_opened, purpose.same_as_before
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: dd25a7d6b0bfcbcc3beda5772e1510289ff74234823f819fe3d2e21ff3e63070
  designer_said: event.message_marked: confirmed in the package, from the CR event.message_marked, purpose.same_as_before
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 091a9902d6c65d3c86e2b5441e0f13af01ee7fe0e1aa92c1b885cf513e63c69d
  designer_said: event.message_sent: confirmed in the package, from the CR event.message_sent, purpose.same_as_before
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: f725ae61ec962cd703147c2ba8ad5b0687733a5b89ef4f9fbfed704fa623b671
  designer_said: event.notice_sent: confirmed in the package, from the CR event.notice_sent
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 36d21030d02a4cb333c3d6ab929cea69ae10a6e7acb6880eec5160dbdf5569ad
  designer_said: event.inbox_listed (decision), event.message_opened (decision), event.message_marked (decision), event.message_sent (decision), event.notice_sent (decision): confirmed in the package, from the CR event.inbox_listed, purpose.same_as_before; event.message_marked, purpose.same_as_before; event.message_opened, purpose.same_as_before; event.message_sent, purpose.same_as_before; event.notice_sent
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 6483786485dbc4e1975c45c49ad0eab4bfee765a16787578fb987275abb1616e
  designer_said: list_inbox/case.newest_first: confirmed in the package, from the CR list_inbox/case.newest_first, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 379518102c9e4f1e2c4a8dd3e0badae0b1531151637e5e483fb761fd00a33cbf
  designer_said: list_inbox/case.empty_inbox: confirmed in the package, from the CR list_inbox/case.empty_inbox, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5d05e40d6f9cdc013921e7724dd97a661b47405c5992a62b1f7ac165ad4d67fa
  designer_said: list_inbox/case.page_past_end: confirmed in the package, from the CR list_inbox/case.page_past_end, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a99d6fe0ebb25a50c2d9ee7378f05619d861c7cdaa1cc3c89dfcb01487709ae3
  designer_said: list_inbox/case.page_not_number: confirmed in the package, from the CR list_inbox/case.page_not_number, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0d3b2a772a35c7cc729949e4c966f6e9fb287545a79b88fb197e8d156c326f7d
  designer_said: list_inbox/case.page_zero: confirmed in the package, from the CR list_inbox/case.page_zero, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e5944df17fc9f37cd76880d42ba79c73c85e389573662787c6cabc08e63743ab
  designer_said: list_inbox/case.page_with_spaces: confirmed in the package, from the CR list_inbox/case.page_with_spaces, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9f0302352740453aed86a5b65daa5c51ce3e121167aad69d3d8c96d7931cbace
  designer_said: list_inbox/case.password_refused: confirmed in the package, from the CR list_inbox/case.password_refused, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5e8c5e52d4811cab1624fb6e104ffda8ab14132dcceaeca69ef808b3132e94c3
  designer_said: list_inbox/case.no_answer: confirmed in the package, from the CR list_inbox/case.no_answer, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f96fc5468b247ff4d67c511ecc301616714b32c22289f4070da1385fe0d4e105
  designer_said: list_inbox/case.stranger: confirmed in the package, from the CR list_inbox/case.stranger, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4551618dc5b72c08e12922ead5b3858afdebfcc9ba8b3de6428416df4d84d8a0
  designer_said: open_message/case.stays_unread: confirmed in the package, from the CR open_message/case.stays_unread, testing.stand_in, open_message/testing.defaults, open_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e95718f6ad49908cde581ae5dde4dac90146c4aebb94b8c6a121ca707c442d87
  designer_said: open_message/case.missing_message: confirmed in the package, from the CR open_message/case.missing_message, testing.stand_in, open_message/testing.defaults, open_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0715acd02b56affb92aece7ba992280096556c216ef7517901321445d669871e
  designer_said: open_message/case.id_not_number: confirmed in the package, from the CR open_message/case.id_not_number, testing.stand_in, open_message/testing.defaults, open_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 04dc8d09a4a4e3e94bc11d9b71c1506bca12c91dfb521a83abfe043721f389f1
  designer_said: open_message/case.id_leading_zero: confirmed in the package, from the CR open_message/case.id_leading_zero, testing.stand_in, open_message/testing.defaults, open_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ca67f73327d15b21df368e745a87b0323af319e682c189981d78f8b1cec314e3
  designer_said: open_message/case.password_refused: confirmed in the package, from the CR open_message/case.password_refused, testing.stand_in, open_message/testing.defaults, open_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0bb993e9da3c7b2833d0c20ce3c5e98010f712c9f985bc018e4c269d21a29763
  designer_said: open_message/case.no_answer: confirmed in the package, from the CR open_message/case.no_answer, testing.stand_in, open_message/testing.defaults, open_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 60f111664f3f129c24fdddc82883a11f9d954c5114a6bf0f7c20afa0078b6547
  designer_said: open_message/case.stranger: confirmed in the package, from the CR open_message/case.stranger, testing.stand_in, open_message/testing.defaults, open_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 37db1c93a5795f32079ff0de061bbdb1729cd32a24ed015dd2413d927178fc7e
  designer_said: mark_message/case.marks_read: confirmed in the package, from the CR mark_message/case.marks_read, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: efb64586ec508f6ee470f47eae11d7cb72a0d184ee19c0c60fa6483ba61712b8
  designer_said: mark_message/case.already_marked: confirmed in the package, from the CR mark_message/case.already_marked, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 140d30c3f913481dc54dfa0ac751af8c21ec7becaf7dede911b146608a612fe2
  designer_said: mark_message/case.flag_stays_unread: confirmed in the package, from the CR mark_message/case.flag_stays_unread, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 49307613ec0d4fde4f356e8065b5cc09b937c4528c581edea6aabf2bac0381f1
  designer_said: mark_message/case.marks_unread: confirmed in the package, from the CR mark_message/case.marks_unread, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a5e6a53067b789b73448d3c179920c006f649c8238f5e19cda595be3e0fe6f40
  designer_said: mark_message/case.missing_message: confirmed in the package, from the CR mark_message/case.missing_message, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: c8d95a8b9fa68baaa390d75f57f67ad2dac9abf24ed5117854f5f46d43d3d6de
  designer_said: mark_message/case.id_not_number: confirmed in the package, from the CR mark_message/case.id_not_number, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9f4246526d06a86e89f79b21f51e154e891348b6180812153854c199ee473b48
  designer_said: mark_message/case.unknown_mark: confirmed in the package, from the CR mark_message/case.unknown_mark, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f77a1d2f718699d9bfe2081a2f7469f825f631c3b03bbec2b3b7c5ac7aa0a775
  designer_said: mark_message/case.password_refused: confirmed in the package, from the CR mark_message/case.password_refused, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 71ac8de6462f3b11633fd4f972c3a31fa36f350219376aca7ca6aeffee44ef70
  designer_said: mark_message/case.no_answer: confirmed in the package, from the CR mark_message/case.no_answer, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 471d279ac1fd77826605ee292055b3e4e373b2952ae3b3f36bdae7a25367dadc
  designer_said: mark_message/case.stranger: confirmed in the package, from the CR mark_message/case.stranger, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 198763844eb60872870cdf798b17e0b1adf6f8620ea4029f5914c44752f3d69b
  designer_said: send_message/case.sends: confirmed in the package, from the CR send_message/case.sends, testing.stand_in, send_message/testing.defaults, send_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 00364f424a463951d751276f7cc763f1ffe6cbbcecbdf952fedcd3f2057fb055
  designer_said: send_message/case.two_addresses: confirmed in the package, from the CR send_message/case.two_addresses, testing.stand_in, send_message/testing.defaults, send_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: c5fb7f5ef1617e9b91e78b1b713b381d2c21ee30fa0f2a201bae85cb0616e40b
  designer_said: send_message/case.no_subject_no_text: confirmed in the package, from the CR send_message/case.no_subject_no_text, testing.stand_in, send_message/testing.defaults, send_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 32e82e709260189756c3f560790641a07b813dc447eac5fba2e0bee2e0d273d1
  designer_said: send_message/case.not_an_address: confirmed in the package, from the CR send_message/case.not_an_address, testing.stand_in, send_message/testing.defaults, send_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 668289029b8c18b2048f104062bff3019ad3e6b0f50d87c3bf0c4354bd2b61f9
  designer_said: send_message/case.no_address: confirmed in the package, from the CR send_message/case.no_address, testing.stand_in, send_message/testing.defaults, send_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 11ef8ee285928a6f8f25b583bbdeab92c0bd631d46f80ef3aa4ec91f7b81bf7f
  designer_said: send_message/case.password_refused: confirmed in the package, from the CR send_message/case.password_refused, testing.stand_in, send_message/testing.defaults, send_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e5e11104a1595a2359ce043ef51865d894d91b9501fad9ca3b69a1dfcafd6d40
  designer_said: send_message/case.no_answer: confirmed in the package, from the CR send_message/case.no_answer, testing.stand_in, send_message/testing.defaults, send_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a157d472976d2c8af6190269c198fa33ca4a00f635e3f9145428232e6c1fcc77
  designer_said: send_message/case.stranger: confirmed in the package, from the CR send_message/case.stranger, testing.stand_in, send_message/testing.defaults, send_message/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 35bec112dc41ef3768bfb153bfcacc10a0e22db1e0a94ad23eebb82d8152035f
  designer_said: send_notice/case.no_address: confirmed in the package, from the CR send_notice/case.no_address, testing.reference, send_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f976bd4397820790ce47478584b8525c59c377630f73204c58ea48833419dd9a
  designer_said: send_notice/case.only_web_contacts: confirmed in the package, from the CR send_notice/case.only_web_contacts, testing.reference, send_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9a32eb009f94e3ea85f1362295fb0aecc8b24fb2a3320a615c3026bcf67d6a3e
  designer_said: list_inbox/case.newest_first (decision), list_inbox/case.empty_inbox (decision), list_inbox/case.page_past_end (decision), list_inbox/case.page_not_number (decision), list_inbox/case.page_zero (decision), list_inbox/case.page_with_spaces (decision), list_inbox/case.password_refused (decision), list_inbox/case.no_answer (decision), list_inbox/case.stranger (decision), open_message/case.stays_unread (decision), open_message/case.missing_message (decision), open_message/case.id_not_number (decision), open_message/case.id_leading_zero (decision), open_message/case.password_refused (decision), open_message/case.no_answer (decision), open_message/case.stranger (decision), mark_message/case.marks_read (decision), mark_message/case.already_marked (decision), mark_message/case.flag_stays_unread (decision), mark_message/case.marks_unread (decision), mark_message/case.missing_message (decision), mark_message/case.id_not_number (decision), mark_message/case.unknown_mark (decision), mark_message/case.password_refused (decision), mark_message/case.no_answer (decision), mark_message/case.stranger (decision), send_message/case.sends (decision), send_message/case.two_addresses (decision), send_message/case.no_subject_no_text (decision), send_message/case.not_an_address (decision), send_message/case.no_address (decision), send_message/case.password_refused (decision), send_message/case.no_answer (decision), send_message/case.stranger (decision), send_notice/case.no_address (decision), send_notice/case.only_web_contacts (decision): confirmed in the package, from the CR list_inbox/case.empty_inbox, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation; list_inbox/case.newest_first, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation; list_inbox/case.no_answer, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation; list_inbox/case.page_not_number, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation; list_inbox/case.page_past_end, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation; list_inbox/case.page_with_spaces, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation; list_inbox/case.page_zero, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation; list_inbox/case.password_refused, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation; list_inbox/case.stranger, testing.stand_in, list_inbox/testing.defaults, list_inbox/testing.notation; mark_message/case.already_marked, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation; mark_message/case.flag_stays_unread, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation; mark_message/case.id_not_number, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation; mark_message/case.marks_read, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation; mark_message/case.marks_unread, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation; mark_message/case.missing_message, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation; mark_message/case.no_answer, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation; mark_message/case.password_refused, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation; mark_message/case.stranger, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation; mark_message/case.unknown_mark, testing.stand_in, mark_message/testing.defaults, mark_message/testing.notation; open_message/case.id_leading_zero, testing.stand_in, open_message/testing.defaults, open_message/testing.notation; open_message/case.id_not_number, testing.stand_in, open_message/testing.defaults, open_message/testing.notation; open_message/case.missing_message, testing.stand_in, open_message/testing.defaults, open_message/testing.notation; open_message/case.no_answer, testing.stand_in, open_message/testing.defaults, open_message/testing.notation; open_message/case.password_refused, testing.stand_in, open_message/testing.defaults, open_message/testing.notation; open_message/case.stays_unread, testing.stand_in, open_message/testing.defaults, open_message/testing.notation; open_message/case.stranger, testing.stand_in, open_message/testing.defaults, open_message/testing.notation; send_message/case.no_address, testing.stand_in, send_message/testing.defaults, send_message/testing.notation; send_message/case.no_answer, testing.stand_in, send_message/testing.defaults, send_message/testing.notation; send_message/case.no_subject_no_text, testing.stand_in, send_message/testing.defaults, send_message/testing.notation; send_message/case.not_an_address, testing.stand_in, send_message/testing.defaults, send_message/testing.notation; send_message/case.password_refused, testing.stand_in, send_message/testing.defaults, send_message/testing.notation; send_message/case.sends, testing.stand_in, send_message/testing.defaults, send_message/testing.notation; send_message/case.stranger, testing.stand_in, send_message/testing.defaults, send_message/testing.notation; send_message/case.two_addresses, testing.stand_in, send_message/testing.defaults, send_message/testing.notation; send_notice/case.no_address, testing.reference, send_notice/testing.defaults; send_notice/case.only_web_contacts, testing.reference, send_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: c6be0341e720fdade1d9e029acc8fa1115816760ab51be344c2fb3526ea748f8
  designer_said: listener.notice: confirmed in the package, from the CR send_notice/input.start, send_notice/reference, policy.notice_service
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: fa71ecec07e80d39b69fd9ffe6cd68fa6457649df846780fdf4e6caeb8e0fb14
  designer_said: listener.wallet_notice: confirmed in the package, from the CR policy.wallet_notice_service, send_notice/input.wallet_notice, setting.wallet_notice_subject, setting.wallet_notice_text
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: caeb6feed476f6f256a9fa598c059bfa235af53953fecd6064714f4693253979
  designer_said: listener.notice (decision), listener.wallet_notice (decision): confirmed in the package, from the CR policy.wallet_notice_service, send_notice/input.wallet_notice, setting.wallet_notice_subject, setting.wallet_notice_text; send_notice/input.start, send_notice/reference, policy.notice_service
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-2
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-3
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-4
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: 76fc9b2cb407d823c8788a071f1f4a720aab188cb85b068c9971200985f8ff19
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, privacy.no_content, send_message/case.sends, send_message/case.stranger, privacy.execution_records
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: dec61d23d73834622ebdd118131c494c1472e7b598caebdedf12feba1b9a90d5
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, privacy.no_content, send_message/case.sends, send_message/case.stranger, privacy.execution_records
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 0
  answer_digest: d56be5cab5cda27e53308caf97685a99055ce8f4210deb5934ecc7d820dab3bf
  designer_said: outside_service.list_inbox: confirmed in the package, from the CR list_inbox/step.ask, list_inbox/rule.valid_page, list_inbox/end.no_such_page, list_inbox/end.listed, list_inbox/end.password_refused, list_inbox/end.no_answer, policy.keeps_nothing, scope.mail_server
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 0
  answer_digest: f3e4db766b988ea11dd6e3a20843c422a3ee91d86e697b624e0dd0575f9c62f2
  designer_said: outside_service.open_message: confirmed in the package, from the CR open_message/step.ask, open_message/rule.valid_message_id, open_message/end.no_such_message, open_message/end.opened, open_message/end.password_refused, open_message/end.no_answer, scope.mail_server
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 0
  answer_digest: 01ae0249e16b6b9abb63bf0d96df244b035f1b000f054df176ffbb2c5b525ad6
  designer_said: outside_service.mark_message: confirmed in the package, from the CR mark_message/step.ask, mark_message/end.marked, mark_message/end.no_change, mark_message/end.not_marked, mark_message/end.outcome_unknown, scope.mail_server
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 0
  answer_digest: 9771f281f063acde6b1685ca86bcbeb4cfa058442abe1f501a228fc3fc204159
  designer_said: outside_service.send_message: confirmed in the package, from the CR send_message/step.send, send_message/end.sent, send_message/end.not_sent, send_message/end.outcome_unknown, scope.mail_server
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 0
  answer_digest: 8ba1b24fe797ca45b5b2d2efe5b0e84260224304106011e5c17a76db189a4b2a
  designer_said: outside_service.send_notice: confirmed in the package, from the CR send_notice/step.send, send_notice/end.notice_sent, send_notice/end.not_sent, send_notice/end.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 0
  answer_digest: e46bfea10208c32a300b4aed28bfb5a7a0412a02ea9390dd82d0e2f17a212e3d
  designer_said: outside_service.list_inbox (decision), outside_service.open_message (decision), outside_service.mark_message (decision), outside_service.send_message (decision), outside_service.send_notice (decision): confirmed in the package, from the CR list_inbox/step.ask, list_inbox/rule.valid_page, list_inbox/end.no_such_page, list_inbox/end.listed, list_inbox/end.password_refused, list_inbox/end.no_answer, policy.keeps_nothing, scope.mail_server; mark_message/step.ask, mark_message/end.marked, mark_message/end.no_change, mark_message/end.not_marked, mark_message/end.outcome_unknown, scope.mail_server; open_message/step.ask, open_message/rule.valid_message_id, open_message/end.no_such_message, open_message/end.opened, open_message/end.password_refused, open_message/end.no_answer, scope.mail_server; send_message/step.send, send_message/end.sent, send_message/end.not_sent, send_message/end.outcome_unknown, scope.mail_server; send_notice/step.send, send_notice/end.notice_sent, send_notice/end.not_sent, send_notice/end.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 0
  answer_digest: 60863d52f6b24398c75f856d5c609b6fad40ee0be739ea08970b0cfe8d715501
  designer_said: service.notice: confirmed in the package, from the CR send_notice/input.start, send_notice/reference, send_notice/step.reply, policy.notice_service, policy.asks_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 0
  answer_digest: fd8b668d578a5faa4efcc26ce8faa0759c7e7cd6c8301e636bafdf1fdbfe1fe7
  designer_said: service.wallet_notice: confirmed in the package, from the CR policy.wallet_notice_service
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 0
  answer_digest: 3827299a28785a95d501aa7dd2b4ca7c2390be46a3bfd51507ea18d2958c70a5
  designer_said: service.notice (decision), service.wallet_notice (decision): confirmed in the package, from the CR policy.wallet_notice_service; send_notice/input.start, send_notice/reference, send_notice/step.reply, policy.notice_service, policy.asks_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: a9b1c70ab91f7e6179b064cd4093bcc7cb0defbfc9bfde15c2a3ddfb11843365
  designer_said: binding.list_inbox: confirmed in the package, from the CR list_inbox/step.ask, policy.keeps_nothing
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: 25684725fa3c30f4a962e3b8a0c9a9be055accd318c5fd22b9e6e5ae77740022
  designer_said: binding.open_message: confirmed in the package, from the CR open_message/step.ask, policy.keeps_nothing
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: 6d065a57a548ac5e6115e596833c6f4e254d84988201ddf3b72fd00548b1e556
  designer_said: binding.mark_message: confirmed in the package, from the CR mark_message/step.ask, policy.keeps_nothing
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: 02a4840862483d9c03f3ea328cdb421ef4e9cfba6fec79c3cabf5ac5aadc87a3
  designer_said: binding.send_message: confirmed in the package, from the CR send_message/step.send, policy.keeps_nothing
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: 0909571d3935838efb7b4d6192526a74cd99f78ba9566c8a90003aa334401836
  designer_said: binding.send_notice: confirmed in the package, from the CR send_notice/step.send
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: 0fe0c44af78167fa030caa09c2341765b310ae52910950714a42f7397c23afc4
  designer_said: binding.list_inbox (platform constraint), binding.open_message (platform constraint), binding.mark_message (platform constraint), binding.send_message (platform constraint), binding.send_notice (platform constraint): confirmed in the package, from the CR list_inbox/step.ask, policy.keeps_nothing; mark_message/step.ask, policy.keeps_nothing; open_message/step.ask, policy.keeps_nothing; send_message/step.send, policy.keeps_nothing; send_notice/step.send
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 6fd40236bcf20815fdfda798f0e1f8edf727c853866f9bbdd614f661bd9ff50b
  designer_said: term.mailbox: confirmed in the package, from the CR term.mailbox
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: e8436f38e8707d2aab276ce62481809dc85a83fc35d38587030c7118708a0ed2
  designer_said: term.inbox: confirmed in the package, from the CR term.inbox
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: b689101d67a315cb872426d7deb4790f4d4f4d9f967f2e97163bad9af44a213c
  designer_said: term.page: confirmed in the package, from the CR term.page
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: becc479cd2def76cde6659d14409d11df8258f64f795453e07f5e9662bd423ba
  designer_said: term.message: confirmed in the package, from the CR term.message
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 2cd519e9d7f6c62e4e107173a2d1630a55926b20817f217959cf43b35ae70d93
  designer_said: term.message_id: confirmed in the package, from the CR term.message_id
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: e6b789c7baf78c19702abe07acf7c7300a29b2e691989afde8d7f2aecdd91783
  designer_said: term.mark: confirmed in the package, from the CR term.mark
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 221a8a1bce7fee912538830ce9f881d2d648157803e7a9070b8d70cc1522f4f2
  designer_said: term.mail_server: confirmed in the package, from the CR term.mail_server
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 486541bc82d2fe9273aba3c412c6d60d01bf130d5cd17e3d8308e051d7cc10e2
  designer_said: term.app_password: confirmed in the package, from the CR term.app_password
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: ec9b9293395b176b87b9320e8e126ba92b30766c268c139d98f544483375dfbe
  designer_said: term.secrets_file: confirmed in the package, from the CR term.secrets_file
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 1bc341d2ce1387375d310717a2ebf4fa658f944d56c8af84bb73e8889ce531f7
  designer_said: term.mailbox_owner: confirmed in the package, from the CR term.mailbox_owner
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 44449ba085d2f53c13de03de1073057ad2f654779abb0c349140d830dbc04d2f
  designer_said: term.name: confirmed in the package, from the CR term.name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 6b625e768134a53b5ec6af07bbb6c9758597eea455032be718688d1c463ac4eb
  designer_said: term.debug_log: confirmed in the package, from the CR term.debug_log
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 8127ab9b429f96d9690b61684048253c9c85c4979cfa3a2827fb4ad9da10a4d2
  designer_said: term.activity_trail: confirmed in the package, from the CR term.activity_trail
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 7b36cd1f6f1e32e307cf0f4c6ced13fd6712e057ec9e14c6dcf6996c4627da9d
  designer_said: term.plain_text: confirmed in the package, from the CR term.plain_text
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 2c962f237e364e61471b2836b4a6f1296d4c91c7ae98ac763cf49303f8ef0a43
  designer_said: term.sent_folder: confirmed in the package, from the CR term.sent_folder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 4a268624479ff3274648bac1868d1d3eb846a7ad5e26c8726c7a53b263c38bf9
  designer_said: term.to: confirmed in the package, from the CR term.to
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: a31877362e8a67235302842c262a58d291b1dfd26284fc9b6cd6710503233fec
  designer_said: term.subject: confirmed in the package, from the CR term.subject
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 3a0d286ab90706b70bb12c2dfb1bc441fa5ed95bb6937f368e28a35bc6a3612e
  designer_said: term.text: confirmed in the package, from the CR term.text
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: c42300bd779598d439dd255cfba5dd8311b1f1270f16eca83df72b089244b6ea
  designer_said: term.reference: confirmed in the package, from the CR term.reference
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: e4addec151eee0facf8f00092a023fde019c2e80e9547e75b0f25ea6e4766174
  designer_said: term.notice: confirmed in the package, from the CR term.notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 36b98b8f971cf9f1303ab0c973310dd178045d8824e77285754c520e97605a55
  designer_said: term.wallet_notice: confirmed in the package, from the CR term.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 4a59bbc3622889e617ad21b447e68503d55923e0a26d6f132093752127681d60
  designer_said: term.mailbox (decision), term.inbox (decision), term.page (decision), term.message (decision), term.message_id (decision), term.mark (decision), term.mail_server (decision), term.app_password (decision), term.secrets_file (decision), term.mailbox_owner (decision), term.name (decision), term.debug_log (decision), term.activity_trail (decision), term.plain_text (decision), term.sent_folder (decision), term.to (decision), term.subject (decision), term.text (decision), term.reference (decision), term.notice (decision), term.wallet_notice (decision): confirmed in the package, from the CR term.activity_trail; term.app_password; term.debug_log; term.inbox; term.mail_server; term.mailbox; term.mailbox_owner; term.mark; term.message; term.message_id; term.name; term.notice; term.page; term.plain_text; term.reference; term.secrets_file; term.sent_folder; term.subject; term.text; term.to; term.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 1b82dd5f0f38ab3fa98df372a113a037b12a94e55f917ab3e175c59f8247c7da
  designer_said: workflow.list_inbox: confirmed in the package, from the CR policy.secrets_file, list_inbox/input.start, policy.check_order, list_inbox/page, list_inbox/step.ask, list_inbox/rule.permission, list_inbox/rule.valid_page, list_inbox/end.no_such_page, list_inbox/end.listed, list_inbox/end.password_refused, list_inbox/end.no_answer, event.inbox_listed, workflow.list_inbox, list_inbox/input.prepare
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: acbd038d7ed8e8942c018fa8d3ab49ebc052cfcefd677129d7a049bf59b34e3f
  designer_said: workflow.open_message: confirmed in the package, from the CR open_message/input.start, policy.check_order, open_message/step.ask, open_message/rule.permission, open_message/rule.valid_message_id, open_message/end.no_such_message, open_message/end.opened, open_message/end.password_refused, open_message/end.no_answer, event.message_opened, workflow.open_message, open_message/message
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 82698e9fab0b4c5c8be975748b957aba2e2039ad814da4fcfbaa78e09dda5c2c
  designer_said: workflow.mark_message: confirmed in the package, from the CR mark_message/input.start, mark_message/step.ask, policy.check_order, mark_message/rule.permission, mark_message/rule.valid_message_id, mark_message/rule.valid_mark, mark_message/end.marked, mark_message/end.no_change, mark_message/end.not_marked, mark_message/end.outcome_unknown, event.message_marked, workflow.mark_message, mark_message/message, mark_message/mark
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: d98773e5cfd3ec81f3a1074066ca3bf71e73c1f34087f838473ad1dd95ede9c0
  designer_said: workflow.send_message: confirmed in the package, from the CR send_message/input.start, send_message/subject, send_message/text, send_message/step.send, policy.check_order, send_message/rule.permission, send_message/rule.has_address, send_message/end.sent, send_message/end.not_sent, send_message/end.outcome_unknown, event.message_sent, workflow.send_message, send_message/to
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 56429c7bcd17401225f7f70604e00f7ef075b48cab489e9c6f3d83a54e0f1487
  designer_said: workflow.send_notice: confirmed in the package, from the CR CR_1:scope.change, CR_1:scope.settled, CR_1:setting.notice_subject, CR_1:setting.notice_text
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 69e4b9304f8f4d411cca993fe3b55fedfdfc0f6239f12b11a86c38267c84e3a8
  designer_said: workflow.list_inbox (decision), workflow.open_message (decision), workflow.mark_message (decision), workflow.send_message (decision), workflow.send_notice (decision): confirmed in the package, from the CR CR_1:scope.change, CR_1:scope.settled, CR_1:setting.notice_subject, CR_1:setting.notice_text; mark_message/input.start, mark_message/step.ask, policy.check_order, mark_message/rule.permission, mark_message/rule.valid_message_id, mark_message/rule.valid_mark, mark_message/end.marked, mark_message/end.no_change, mark_message/end.not_marked, mark_message/end.outcome_unknown, event.message_marked, workflow.mark_message, mark_message/message, mark_message/mark; open_message/input.start, policy.check_order, open_message/step.ask, open_message/rule.permission, open_message/rule.valid_message_id, open_message/end.no_such_message, open_message/end.opened, open_message/end.password_refused, open_message/end.no_answer, event.message_opened, workflow.open_message, open_message/message; policy.secrets_file, list_inbox/input.start, policy.check_order, list_inbox/page, list_inbox/step.ask, list_inbox/rule.permission, list_inbox/rule.valid_page, list_inbox/end.no_such_page, list_inbox/end.listed, list_inbox/end.password_refused, list_inbox/end.no_answer, event.inbox_listed, workflow.list_inbox, list_inbox/input.prepare; send_message/input.start, send_message/subject, send_message/text, send_message/step.send, policy.check_order, send_message/rule.permission, send_message/rule.has_address, send_message/end.sent, send_message/end.not_sent, send_message/end.outcome_unknown, event.message_sent, workflow.send_message, send_message/to
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 2
  answer_digest: d34af7ce52b9dd642ca45b8086732674d8016f1881a19edcef8e14b3b6c24046
  designer_said: profile.authority: confirmed in the package, from the CR CR_2:scope.owner_principal
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: e1369df8375af8d308293fe7dcb699cf34e650bb51a31c0929ac382485c0ce68
  designer_said: actor.mailbox_owner: confirmed in the package, from the CR CR_2:actor.mailbox_owner, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: d14f13e5c0bd059adad4be8e9f9bb618526e4b0a11f8576ff664293d59548f96
  designer_said: actor.web_contacts: confirmed in the package, from the CR CR_2:actor.web_contacts, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: 4573d3f511a9f7cfd0dd808fe1501201b35f01d443e8e3effef22b952ace2b6a
  designer_said: actor.mailbox_owner (decision), actor.web_contacts (decision): confirmed in the package, from the CR CR_2:actor.mailbox_owner, CR_2:scope.change; CR_2:actor.web_contacts, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: d2e1275e1de405c1aa58b7111a11191125812c3f1a0445fc981d648a33d16d77
  designer_said: workflow.list_inbox: confirmed in the package, from the CR CR_2:workflow.list_inbox, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: a94dfb302efa3c573d766e2e2c9ef0a8814381c43faae07bb9036fff4b3fca4e
  designer_said: workflow.open_message: confirmed in the package, from the CR CR_2:workflow.open_message, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: d4b5960a89059829bed04793f0e2fe19a7031b0ce3562f05250afaf05a81b460
  designer_said: workflow.mark_message: confirmed in the package, from the CR CR_2:workflow.mark_message, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: a0c0117919e869ee2690121a2f0d66009f1d1cb80c474f1f872f08885fa6d0d3
  designer_said: workflow.send_message: confirmed in the package, from the CR CR_2:workflow.send_message, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: e0181333e4b646e7cb373bd4792a889c84b8969eda9cf43f7a2edd29c8c897c5
  designer_said: workflow.send_notice: confirmed in the package, from the CR CR_2:workflow.send_notice, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: c82a2bdc64be20894e6eb260582ee119c0106d7637e3dd26952e3ff5254f3f72
  designer_said: workflow.list_inbox (decision), workflow.open_message (decision), workflow.mark_message (decision), workflow.send_message (decision), workflow.send_notice (decision): confirmed in the package, from the CR CR_2:workflow.list_inbox, CR_2:scope.change; CR_2:workflow.mark_message, CR_2:scope.change; CR_2:workflow.open_message, CR_2:scope.change; CR_2:workflow.send_message, CR_2:scope.change; CR_2:workflow.send_notice, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
```
