Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796494158;
	b=CWrY+nNKFghbxQBPIvsUVVyLX9MqFQQsYv1Np0C7n6CBsJUBGZL163Ovq/aLBOTwI466
	 CEJz7Uhpc1sNg/tzEJkhT0sSf4UfYvd7Io19YculotaLAM5YKNElTGGYO+B5nnYRCTevV
	 N6kidtpyR7SWXclKIx6JPa2z03c2hOxc3ql210aDI73eAh16PhbkSq1Kne6RDXEs02KVD
	 Y6oiVNcUXz2RONB/1qlQJRcW8ZWJVQKBc4INJIpyY5XG30sWYvQUdiLfohmndC7Lv7wRs
	 5KVzlKV4zJrXNLl29r4r0IygvQ3wBrGr33UJpu9cT2NWPOOzm/bsUfHo0kZ+NQ4ugLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494158;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Eil9NwqTpLpnybzKdKeD+/UutphXYKyxFCQbO1Ko1LE=;
	b=tLqU2B+2qZl1kiXu1AdL9D35CqgW7VWfDJAjYylQyIaI89nOlmuxnl0KE3vQRoASPhYg
	 5iEcToxvEbGETjWwnRxq4+d/nbvg7uwPYlpJj/aK0y3MZPHBifRt5EQT5qBlFDQs9MSjo
	 LfxA1ODqnnJSjZsdZIZiT1QV7k5jLwPRUkiIYTYo0vBDr5nQA8AfP5HLC//xIOi39oxu5
	 +X1u/wd8vHTtaWfo1ZN0LoY4NJw2oAw5pqYw6aae8XkOJhJ139tk4elASgp0A3IAOKFUU
	 kqyyQA8Hcqgg8mDhbYvwZ5uRIC/IbNagbIkRkzzgzGRmbc2G2ODI3Xg8Kz0a3H/7U0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fv3wBKrp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC98C606A337;
	Sat,  5 Dec 2026 18:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fv3wBKrp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796494158;
	b=q4u8GS1/mSEe5eXrIOMETB+MGs1Gdu+/C0g4zW8ifm36hflXMHUSoSazUDEcouKiLEWa
	 PJrrUCNaJ6RVml7g/ojwC3Rqklh5AZ9gORzSs1LM90i/W962TShjdwWvQs9MnitINvvPO
	 s1EqZcR8MNeCjOIEuj1GoWisK43kQVrwiz4JYiltVvAiDIBSs5XGaHwhmhEfBRFXBvKxQ
	 93++UpjQoc3thRD7DaUQWrr/vDkdI1vsAlRrMlKn2zBsiRfmx+6Lst5wYa88/WIZfE/tY
	 2WBm6VFXkhQJ8LajgBw/wf0oe8Ti440uqiSofnGwODwDeDDX2va81asmtAVHSIpZ7QQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796494158;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Eil9NwqTpLpnybzKdKeD+/UutphXYKyxFCQbO1Ko1LE=;
	b=YgzEGWgtkoGR7lJevc0bpjI++6Q0PPx75950JjEjMe6p5hVS6cc4ZuKzyJ1iEsojF4+t
	 6QXKI6wQoX+tuUOuJ4zfp54sfJH+XknLUd3PRuNOd4LrpMsRTYuXvDrHsBschm+eTOkO3
	 IPOe4q/Br61J6OBsiSB1+oMUCo3oo1+GKi5AoY+42C5cPEHyXoYBK0MGzsjuPniDZ6AY2
	 tHUhvre7EPAA5ELwAGYZERqpvtvQvxmqoS+f1lHxpliw9YLaeI6WppdcemMr1veXQykTn
	 H1Jwdu87UF7bQDu5XBIg9ifmCp+SOKUI/EWyNFGmiwIQfE5A2srV3tb+MlTKv08E/kg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6723B1F00A13;
	Sat,  5 Dec 2026 18:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796494158;
	bh=Eil9NwqTpLpnybzKdKeD+/UutphXYKyxFCQbO1Ko1LE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fv3wBKrpr/L5xQ7I33UkupxCpIyV5PKcwMQw/t7MtZHlNPyqEp9jUIw46RrPLIvA6
	 BB6XJguX8ZadEpbAFm9dVTp2t+TPbq5fmIWJnWeu4jM6dguza3oBJXH3T4tCAEdgbu
	 0znCP0yGG65flGba4wN1yfIGZQk5vVJbYB3kVEhca7oAJ6d5jinEevBqzOk3wgqm8y
	 jE2Ybe+8PjSferBz7M1M/HY6i5u4+He9UDgnBsYnT0oEVrGHr8UY6c8qcILzuezwT1
	 tu/v8yyJ6bdm0vV9x0O+qqp59m1ITBbCQZGurEjbBGjSyCBKF1SNJIix+Zhj9nMyoM
	 Qc1lvo6QkjWwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E818E5041B;
	Sat,  5 Dec 2026 18:09:16 +0000 (UTC)
From: Binoy Ravindran via B4 Relay <devnull+binoy.vt.edu@kernel.org>
Date: Sat, 05 Dec 2026 13:08:51 -0500
Subject: [PATCH v5 4/4] livepatch: Wait for exiting tasks around a
 transition
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-klp-series-v3-v5-4-3d60c8ea9316@vt.edu>
References: <20261205-klp-series-v3-v5-0-3d60c8ea9316@vt.edu>
In-Reply-To: <20261205-klp-series-v3-v5-0-3d60c8ea9316@vt.edu>
To: "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, 
 Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, 
 Petr Mladek <pmladek@suse.com>, Joe Lawrence <joe.lawrence@redhat.com>, 
 Song Liu <song@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
 Jiri Kosina <jikos@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
 Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>
Cc: rcu@vger.kernel.org, linux-kernel@vger.kernel.org, 
 live-patching@vger.kernel.org, Yafang Shao <laoar.shao@gmail.com>, 
 Jaidev Shastri <jaidevshastri@vt.edu>, Binoy Ravindran <binoy@vt.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796494155; l=11084;
 i=binoy@vt.edu; s=20261123; h=from:subject:message-id;
 bh=nP5dE/A083LyU9NRQ4/8hLH6cj99fU/qG2jZexAi2kE=;
 b=pqqSyPQ0XjSOTtrMkTJYsL+63m0yvmNZfsFe75v5tNyaCUka/I2EEb4jASULl81zOle4sJa/W
 56obDc0IKFfCNGQwZROTLI56fKI+CsspCIxT2t7lUh7tgzF4fvwA065
X-Developer-Key: i=binoy@vt.edu; a=ed25519;
 pk=4cNdKPHP0InmhK/9bb7Tm2ZMUXUvLGfw1pmVt5b98fA=
X-Endpoint-Received: by B4 Relay for binoy@vt.edu/20261123 with
 auth_id=1622
X-Original-From: Binoy Ravindran <binoy@vt.edu>
Reply-To: binoy@vt.edu
Content-Transfer-Encoding: 7bit

From: Binoy Ravindran <binoy@vt.edu>

A task that is past exit_notify() is no longer on the task list, but it
still runs do_exit() and its callees.  The transition neither checks its
stack nor sets its patch_state.  Two things can go wrong:

  1. When the transition completes, it can remove code that such a task
     still runs.  The task faults when it wakes up and returns into the
     freed module memory.

  2. A task that was already in the exit window when the transition
     started keeps a stale patch_state.  If it then calls a function in
     transition, klp_ftrace_handler() warns, or picks the wrong version
     of the function.

Both can be reproduced by making exiting tasks sleep after exit_notify()
with a test-only hook, while two livepatches replace each other in a
loop.  With a 2 s sleep, 6 of 6 runs crash from (1).  With the patched
function called after the sleep, 24 of 24 runs warn from (2).

Wait for the exit window, using its SRCU read side:

  - In klp_init_transition(), before func->transition is set, wait for
    the tasks in the window to leave it.  Tasks that enter it later were
    on the task list and are initialized as usual.

  - In klp_try_complete_transition(), once every other task has
    switched, start a polled SRCU grace period.  Tasks do not switch
    back, so the retries only poll it, every 10 ms, without walking the
    tasks again.  klp_mutex is not held across a long wait, and a task
    stuck in the window, for example after a recursive fault, delays the
    transition like any other task that cannot switch.  A forced
    transition does not wait for it.

The wait in klp_init_transition() holds klp_mutex, and a task stuck in
the exit window can make it last indefinitely.  It could even deadlock:
a task that loads a livepatch inside a PID namespace whose init is
exiting waits for that init, which waits in zap_pid_ns_processes() for
the task.  So the wait is killable.  klp_init_transition() returns
-EINTR if the enabling or disabling task gets a fatal signal, after
undoing its setup, and its callers pass the error on.  In the example
above, the init sends the loading task SIGKILL, so it gives up and exits.

Tasks that already left the window run with preemption disabled until
their final context switch, and they can still call patched functions
such as __schedule().  Wait for them with klp_synchronize_transition() in
both places.  synchronize_rcu() is not enough: __schedule() reports the
RCU quiescent state in rcu_note_context_switch(), before switch_to().

Fixes: d83a7cb375ee ("livepatch: change to a per-task consistency model")
Link: https://lore.kernel.org/live-patching/CALOAHbA9WHPjeZKUcUkwULagQjTMfqAdAg+akqPzbZ7Byc=qrw@mail.gmail.com/
Suggested-by: Paul E. McKenney <paulmck@kernel.org>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Binoy Ravindran <binoy@vt.edu>
---
 kernel/livepatch/core.c       |   9 +++-
 kernel/livepatch/transition.c | 122 +++++++++++++++++++++++++++++++++++++++++-
 kernel/livepatch/transition.h |   2 +-
 3 files changed, 129 insertions(+), 4 deletions(-)

diff --git a/kernel/livepatch/core.c b/kernel/livepatch/core.c
index 517fe427ff92d..d5ef8cab4e3d6 100644
--- a/kernel/livepatch/core.c
+++ b/kernel/livepatch/core.c
@@ -1015,6 +1015,7 @@ static int klp_init_patch(struct klp_patch *patch)
 static int __klp_disable_patch(struct klp_patch *patch)
 {
 	struct klp_object *obj;
+	int ret;
 
 	if (WARN_ON(!patch->enabled))
 		return -EINVAL;
@@ -1022,7 +1023,9 @@ static int __klp_disable_patch(struct klp_patch *patch)
 	if (klp_transition_patch)
 		return -EBUSY;
 
-	klp_init_transition(patch, KLP_TRANSITION_UNPATCHED);
+	ret = klp_init_transition(patch, KLP_TRANSITION_UNPATCHED);
+	if (ret)
+		return ret;
 
 	klp_for_each_object(patch, obj)
 		if (obj->patched)
@@ -1057,7 +1060,9 @@ static int __klp_enable_patch(struct klp_patch *patch)
 
 	pr_notice("enabling patch '%s'\n", patch->mod->name);
 
-	klp_init_transition(patch, KLP_TRANSITION_PATCHED);
+	ret = klp_init_transition(patch, KLP_TRANSITION_PATCHED);
+	if (ret)
+		return ret;
 
 	/*
 	 * Enforce the order of the func->transition writes in
diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 33095e888e10c..fb033483d02dd 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -426,6 +426,36 @@ static void klp_send_signals(void)
 	read_unlock(&tasklist_lock);
 }
 
+/*
+ * Tasks in the exit window, between exit_tasks_rcu_start() and
+ * exit_tasks_rcu_finish(), are no longer on the task list, so the stack
+ * checks above do not see them.  They may still run code that the cleanup
+ * is about to remove.  Once every other task has switched, start an SRCU
+ * grace period for the window and poll it.  Tasks do not switch back, so
+ * the retries only poll, every 10 ms, without walking the tasks again.
+ * klp_mutex is not held across the wait, a task stuck in the window delays
+ * the transition like any other task that cannot switch, and a forced
+ * transition does not wait for it.
+ *
+ * Return true if the transition must wait; it has then been rescheduled.
+ */
+static unsigned long klp_exit_cookie;
+static bool klp_exit_cookie_valid;
+
+static bool klp_wait_exiting_tasks(void)
+{
+	if (klp_transition_patch->forced)
+		return false;
+	if (!klp_exit_cookie_valid) {
+		klp_exit_cookie = start_poll_synchronize_rcu_tasks_exit();
+		klp_exit_cookie_valid = true;
+	}
+	if (poll_state_synchronize_rcu_tasks_exit(klp_exit_cookie))
+		return false;
+	schedule_delayed_work(&klp_transition_work, msecs_to_jiffies(10));
+	return true;
+}
+
 /*
  * Try to switch all remaining tasks to the target patch state by walking the
  * stacks of sleeping tasks and looking for any to-be-patched or
@@ -443,6 +473,16 @@ void klp_try_complete_transition(void)
 
 	WARN_ON_ONCE(klp_target_state == KLP_TRANSITION_IDLE);
 
+	/*
+	 * Every task already switched: only the tasks in the exit window are
+	 * left.  Tasks do not switch back, so do not walk them again.
+	 */
+	if (klp_exit_cookie_valid) {
+		if (klp_wait_exiting_tasks())
+			return;
+		goto exiting_done;
+	}
+
 	/*
 	 * Try to switch the tasks to the target patch state by walking their
 	 * stacks and looking for any to-be-patched or to-be-unpatched
@@ -478,6 +518,9 @@ void klp_try_complete_transition(void)
 	}
 	cpus_read_unlock();
 
+	if (complete && klp_wait_exiting_tasks())
+		return;
+
 	if (!complete) {
 		if (klp_signals_cnt && !(klp_signals_cnt % SIGNALS_TIMEOUT))
 			klp_send_signals();
@@ -493,6 +536,18 @@ void klp_try_complete_transition(void)
 		return;
 	}
 
+exiting_done:
+	/*
+	 * Tasks that already left the exit window run with preemption disabled
+	 * until they finally stop in TASK_DEAD state, and they may still call
+	 * patched functions such as __schedule().  Make sure that they stopped
+	 * running before the code they may run is removed.
+	 *
+	 * synchronize_rcu() is not enough: __schedule() reports the RCU
+	 * quiescent state before switch_to().
+	 */
+	klp_synchronize_transition();
+
 	/* Done!  Now cleanup the data structures. */
 	klp_resched_disable();
 	patch = klp_transition_patch;
@@ -551,12 +606,52 @@ void klp_start_transition(void)
 	klp_signals_cnt = 0;
 }
 
+/*
+ * Wait for the tasks in the exit window to leave it.  Return -EINTR if the
+ * current task gets a fatal signal first.
+ */
+static int klp_wait_exiting_tasks_killable(void)
+{
+	unsigned long cookie = start_poll_synchronize_rcu_tasks_exit();
+
+	while (!poll_state_synchronize_rcu_tasks_exit(cookie)) {
+		if (fatal_signal_pending(current))
+			return -EINTR;
+		schedule_timeout_killable(msecs_to_jiffies(10));
+	}
+	return 0;
+}
+
+/*
+ * Undo klp_init_transition() before any func->transition was set.  Like
+ * klp_complete_transition(), this only resets the tasks on the task list
+ * and the idle tasks.
+ */
+static void klp_undo_init_transition(void)
+{
+	struct task_struct *g, *task;
+	unsigned int cpu;
+
+	read_lock(&tasklist_lock);
+	for_each_process_thread(g, task)
+		task->patch_state = KLP_TRANSITION_IDLE;
+	read_unlock(&tasklist_lock);
+
+	for_each_possible_cpu(cpu) {
+		task = idle_task(cpu);
+		task->patch_state = KLP_TRANSITION_IDLE;
+	}
+
+	klp_target_state = KLP_TRANSITION_IDLE;
+	klp_transition_patch = NULL;
+}
+
 /*
  * Initialize the global target patch state and all tasks to the initial patch
  * state, and initialize all function transition states to true in preparation
  * for patching or unpatching.
  */
-void klp_init_transition(struct klp_patch *patch, int state)
+int klp_init_transition(struct klp_patch *patch, int state)
 {
 	struct task_struct *g, *task;
 	unsigned int cpu;
@@ -597,6 +692,28 @@ void klp_init_transition(struct klp_patch *patch, int state)
 		task->patch_state = initial_state;
 	}
 
+	/*
+	 * Tasks in the exit window were not visited above, so their patch_state
+	 * is stale.  Once func->transition is set, klp_ftrace_handler() would
+	 * warn about them, or run the wrong version of a function for them.
+	 * Wait for them to leave the window.  Tasks that enter it later were on
+	 * the task list above.  The wait can be long, or never end if a task is
+	 * stuck in the window, so the caller can interrupt it with a fatal
+	 * signal.
+	 *
+	 * Tasks that already left the window run with preemption disabled until
+	 * they finally stop, and may still call functions such as __schedule().
+	 * Make sure that they stopped running as well.  synchronize_rcu() is not
+	 * enough: __schedule() reports the RCU quiescent state before
+	 * switch_to().
+	 */
+	if (klp_wait_exiting_tasks_killable()) {
+		klp_undo_init_transition();
+		return -EINTR;
+	}
+	klp_synchronize_transition();
+	klp_exit_cookie_valid = false;
+
 	/*
 	 * Enforce the order of the task->patch_state initializations and the
 	 * func->transition updates to ensure that klp_ftrace_handler() doesn't
@@ -623,6 +740,8 @@ void klp_init_transition(struct klp_patch *patch, int state)
 	klp_for_each_object(patch, obj)
 		klp_for_each_func(obj, func)
 			func->transition = true;
+
+	return 0;
 }
 
 /*
@@ -666,6 +785,7 @@ void klp_reverse_transition(void)
 	 * prepare for the reverse transition.
 	 */
 	klp_transition_patch->enabled = !klp_transition_patch->enabled;
+	klp_exit_cookie_valid = false;
 	klp_target_state = !klp_target_state;
 
 	/*
diff --git a/kernel/livepatch/transition.h b/kernel/livepatch/transition.h
index 322db16233de1..1070ac65abf56 100644
--- a/kernel/livepatch/transition.h
+++ b/kernel/livepatch/transition.h
@@ -6,7 +6,7 @@
 
 extern struct klp_patch *klp_transition_patch;
 
-void klp_init_transition(struct klp_patch *patch, int state);
+int klp_init_transition(struct klp_patch *patch, int state);
 void klp_cancel_transition(void);
 void klp_start_transition(void);
 void klp_try_complete_transition(void);

-- 
2.39.5


