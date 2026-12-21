Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864914;
	b=Vjr1sCSoZxJYGWiREwcSId3TBk8x5c5f4ztRqn2fDkiE/ZgxOWANpmDgrzQnrTjq4BmU
	 QoQNzYtB9yys5W6rge8SK4OnAwlG9Fzy8VGaUm2wjH8FaNP8u7uWNPYUNpIrOPIzYVelT
	 U/RNwz+t0i6q2i8+jET2aZq1ZZhulAsVvwkopxA3WEvWcMJZGLtBLpmzm2cgC09IHUyRj
	 kIHpdHOEXCFEK+qOYCcpSuSzjQJ5ddEZSlMSVWX8r9+BgZ0oGtz18ljPMtptgsa+PUrTF
	 pEFMGsIXJ2JcL0Dh6b/mDLGpe1XVkXrSoMhNDJ1ud/fWTrIDqoDXE0hdbVEt+Y1F7Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864914;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NZhYvEZRZZ8OniW2VZqWrRIcroy+J+B3WxPSnc9W0Uo=;
	b=WTNFXHY5wgd6fQlQZIOjgyt6Zjw6DCKGZzW600Ajf9IKIOzxE7jZGpdSSbdOQ8MxIeCD
	 RAzsYvUm2GA6zTJWUKe5vB3hb9cMRptzWAnUyLpPBVwn+7zSmSgHIdMVsFiqQRn62RSgj
	 wHTVZ5rfipxG5I2ypT2RFJXFR+7grhwbEsLOQXLcFtqR98gCY8v9hTAuDiIv72pfOvqyW
	 Rf7+nBNK42QoyCBYRVSzqbuHxrm+0qbTF0qxiKuX1t8pv6hGOXVwxRl4SZGjjl7ledwXp
	 Qiyio34K+M5e60eOt9KzyONSk4WjmULYrlQjNZHOtTVJGH6YNMv47ytfdJx51RYFcqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnMLe2Zk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349B8606A31A
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 14:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnMLe2Zk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DD421F000D9;
	Mon, 21 Dec 2026 14:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864913;
	bh=NZhYvEZRZZ8OniW2VZqWrRIcroy+J+B3WxPSnc9W0Uo=;
	h=From:To:Cc:Subject:Date;
	b=FnMLe2Zk8v7Q6lLOmufKSeiDR8WcJNCyER7GCmRK1ihQyQppGRqyiQTutn+FosV0P
	 gvlVUkyVLk22fJ6Rri7R3L0W+s2nnG/4ClHVBk1/pkF4exJkHSdRxcDJxRVDWYGFkH
	 i7oRoajOTDUWuOlyCDbl+X7cVT95r951Z+8NqKeigHCWCV+suJUDWjdCH7iz/pNGdS
	 OWagbLzKILvRFg7KIS9hoXNB1gxY9uRVKuRbg4qbQQ8YxR6IYVbwrMrhTgDSTloaM3
	 EDubDofqCCiUeU5NSlllFycWwiPHRaBr8FQJb75cHROWmkfRUWVn8rE/ypm1ywPgYN
	 AdO+fm96/751w==
From: Puranjay Mohan <puranjay@kernel.org>
To: rcu@vger.kernel.org,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Joel Fernandes <jfern@kernel.org>
Cc: Puranjay Mohan <puranjay@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>
Subject: [PATCH 0/2] rcu: Keep duplicate call_rcu() detection working on the deferred path
Date: Mon, 21 Dec 2026 06:54:39 -0800
Message-ID: <20261221145459.1796926-1-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Joel reported [1] that since call_rcu() started deferring registrations
made with interrupts disabled, CONFIG_DEBUG_OBJECTS_RCU_HEAD no longer
catches a double call_rcu() before it does damage.  The deferral stages
the callback on an llist using the rcu_head itself as the node, and the
duplicate check only runs when the irq_work re-issues it, so the second
call_rcu() has already rewritten ->next by then.  Depending on where the
first registration is, this drops the callbacks staged behind it or
truncates ->cblist.  With a test module doing a double call_rcu() under
local_irq_save(), Tree RCU loses valid callbacks and then warns in
rcu_do_batch(), and Tiny RCU calls a NULL callback.

Patch 1 follows Joel's suggestion of staging through separate entries
when debug objects is enabled, so that the rcu_head is not linked
anywhere until it has been checked.  Compared to his draft:

 - Entries come from a small per-CPU reserve first and only then from
   kmalloc_nolock().  kmalloc_nolock() always fails on architectures
   without cmpxchg-double (riscv, powerpc, arm32, ...), in NMI on UP,
   and in hardirq/NMI on PREEMPT_RT, which covers most Tiny RCU users.
   On riscv the draft still oopsed.

 - ->func is still written at registration, as rcu_head_after_call_rcu()
   expects it to be set once call_rcu() returns.

 - Tiny RCU drains the deferred callbacks before invoking callbacks.
   Without an irq_work interrupt (riscv UP, for example) the drain waits
   for the next tick, by which time the original may have been invoked
   and the duplicate looks like a new callback.

I also looked at doing the check at registration instead, as SRCU now
does.  That is not safe in NMI, and it would bring back the reentrancy
the deferral was added for: rcuhead_is_static_object() is called with
the debug objects bucket lock held, so an fentry program there calling
bpf_call_rcu() would nest debug_object_activate() inside itself.

Duplicate detection is still best effort if both the reserve and
kmalloc_nolock() fail, and on Tree RCU if the drain runs late on an
architecture without an irq_work interrupt.  That is no worse than
before.

Patch 2 extends the rcutorture object_debug test to register duplicates
with interrupts disabled, and fails it if a callback that was not
duplicated never runs.  Without patch 1, Tree RCU warns and cb_barrier()
hangs.

Tested in KVM guests on arm64 and x86 (gcc and clang, with KASAN and
lockdep, plus x86 PREEMPT_RT), and on riscv64 UP (Tiny RCU) under QEMU,
with a module exercising the duplicate cases and with rcutorture
object_debug=1 for the rcu, srcu, srcud, tasks and tasks-tracing
flavors, including nmi_calls and CPU hotplug.

One thing I noticed while looking at this: commit 7f7a6706353d ("srcu:
Detect duplicate callback enqueue at registration") runs
debug_rcu_head_queue() in __call_srcu() before deciding whether to
defer, so it can now run in NMI, and call_rcu_tasks_trace() goes through
there too.  I have left that alone here.

Based on rcu/dev (0c7ec26b4d8e).

[1] https://lore.kernel.org/rcu/20261104144408.GA250870@joelbox/

Puranjay Mohan (2):
  rcu: Stage deferred callbacks through separate entries with debug
    objects
  rcutorture: Test duplicate callbacks with interrupts disabled

 kernel/rcu/rcu.h        | 57 +++++++++++++++++++++++++++++++++++++++++
 kernel/rcu/rcutorture.c | 38 +++++++++++++++++++++++++++
 kernel/rcu/tiny.c       | 32 ++++++++++++++++++++++-
 kernel/rcu/tree.c       | 25 +++++++++++++++---
 kernel/rcu/tree.h       |  1 +
 5 files changed, 149 insertions(+), 4 deletions(-)

-- 
2.53.1-Meta

