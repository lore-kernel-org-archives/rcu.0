Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871628;
	b=k6GNsPlwTPeUgFOG2Dk+dewWBdVe6eZG76o7B77NWTgUDnz9ECljmERy4Tm5CRqPJEH9
	 V1dCBlM1z2MKN2/cd8Ooj1pVjIJlIzcKEvwVG+q5ykgSVjIB9gNYkFFOgdLquQIT0c+vD
	 EhKt0L0uyUcZOSyk6BS+Tqv9jYL2hgom/d39fQCuKm9hm6SmhsGowIxqSV68v28oE5MVV
	 dHH+zUKtRIgtLidouwZYM9e/VMWc/aFymF3/U6yM/YrLuO+5ceNdv/DDzKwkE/2msB5Jv
	 ghyMNksE1QUslIf2a5Ejkwv6O0yPGjkwEzSXX2J6aYeP1oOn3Zqbpji4vxeMidWYfPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871628;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QLli8brOUtCUKb+cfvuue9sMSp2zZP1lVlCmst8FGqk=;
	b=pjqB7tyNzvNulskTs1TlUE7BsBgYozo4/RsmLkRvMiLfR+c6Wgh168SDP9dkN98WHZ2i
	 wmhSCG23MRU9m36qoEPwy4sv0qCkKg6CLrsl4kFKdL0TDO+iscutAvL8mEanwppySpSa7
	 9bsSrmxS9FnpXNPpiS4uG8Y4+jNNIr3saSzmGnJqFBSyYVc8Cnwz3VfAzngffwzGgkyJU
	 /sQFUn0lKO2uD1c/5VBDbv7Un2SjUgAYn6h/bsI7sC9OxLOZyDNODCPacdqW8tvM/Fqjd
	 TchsEBKwtzY+exsoRD+471vBbo8qZDb093PlsElTbOmluuZNgan7yLHNXFnAmSTMKDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ms0fFmJ3;
	arc=none smtp.remote-ip=95.215.58.238
Received: from mta1.migadu.com (out-238.mta1.migadu.com [95.215.58.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3410606A32E
	for <rcu@vger.kernel.org>; Thu, 10 Dec 2026 03:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3410606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ms0fFmJ3
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ELEJV5WJD5qV16Ipml1GtK3lYWVmzqFzU7Mw6MTw6JQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796871626; v=1; x=1797476426;
 b=Ms0fFmJ3Isn3QS02Iz5jtXJVcslVT3c+yqW7cpB8qseJRM27uT4lMWY2s1rrXID6Eg1O0GQ0
 UEPKVXIY2kIzd+eUUJSRApnUXLONEJNqeXvlw5RzjPjWumzttaMxUnLoqEORlQPoBzPNoRwSS0h
 ziupre9aiEMmY9A1mGNaj/Ws=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f6470247f0b8359a;
	Thu, 10 Dec 2026 03:00:25 +0000
X-Mizu-Trace-ID: f6470247f0b8359a
X-Migadu-Flow: FLOW_OUT
From: Zqiang <qiang.zhang@linux.dev>
To: paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	jfern@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	qiang.zhang@linux.dev
Subject: [PATCH v2] rcutorture: Wait for in-flight ->deferred_free() before final cb_barrier()
Date: Thu, 10 Dec 2026 11:00:21 +0800
Message-ID: <20261210030021.127695-1-qiang.zhang@linux.dev>
X-Mailer: git-send-email 2.48.1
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

The deferred_free callback that has passed the torture_must_stop_irq()
check inside rcu_torture_cb() but not yet reached cur_ops->deferred_free()
can be interrupted or preempted(on PREEMPT_RT) across the entire cleanup
sequence. it late re-queue itself behind cb_barrier()'s own callback,
so the barrier missed it:

      CPU0                                         CPU1
                                      rcu_torture_cb()
                                        torture_must_stop_irq() == false

rmmod rcutorture:
rcu_torture_cleanup()
  torture_cleanup_begin()
  stop all kthreads
  cur_ops->barrier()

                                         cur_ops->deferred_free()
                                         "insert this callback after
                                          barrier's callback"
                                       rcu_torture_cb() return

  ->barrier() return

  cur_ops->cleanup()
  "for srcu the WARN may happen"

  module text freed

                                         fires into freed module text
                                         when the rcu_torture_cb() is
                                         invoked again

This commit inserts a synchronize_rcu() before the final cb_barrier().
not just rcu, the srcu and rcu-tasks all invoke callbacks under
local_bh_disable(), so this wait should be synchronize_rcu() and not
cur_ops->sync(), because an srcu or rcu-tasks grace period would not
wait for these bh-wrapped readers. its wait any in-flight callbacks
to complete and ensured that must_stop_irq is visible after the
synchronize_rcu() return.

Signed-off-by: Zqiang <qiang.zhang@linux.dev>
---
 kernel/rcu/rcutorture.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 68565d2ba6a0..e1bc604e6e51 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -4730,6 +4730,10 @@ rcu_torture_cleanup(void)
 	if (rcu_torture_can_boost() && rcutor_hp >= 0)
 		cpuhp_remove_state(rcutor_hp);
 
+	// Wait for running cur_ops->deferred_free() callbacks.
+	if (cur_ops->deferred_free)
+		synchronize_rcu();
+
 	/*
 	 * Wait for all RCU callbacks to fire, then do torture-type-specific
 	 * cleanup operations.
-- 
2.48.1

