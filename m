Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731060;
	b=tkalBV1mQqHfvDX514/YyUyvSSAxEInReCMSb/xwC/wnJqkrJiQnW41sb+w0uosn2Apa
	 K24P5gvCPGcCMUr1MLsD5gOpp6QheTcWxaU6+bOoW9YHKQZgAa9+eFLvbfmUawdiYiBCh
	 ZnzuPam+JL+h7gaCwijYyPCqDAVgxkOCkTeU+hiTj/B1RHj5a2P+9Vx6RA4n+wPZ5olvp
	 VbjTlTDYSeS9JUQSjq5MQvePTmKSTBNfTLm1ttD7kQkyqjj6sD59DkksvGbd//o1LaCnV
	 Q3qf5GvYRxy+4CwZzBXCvYanMOZGpBqTGjhSD1roeJKLJTKY3oa12nQzCbPev0G2/1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731060;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer;
	bh=gG9rhunHPLnCV9Q0Jp81V9BwFXrMxqZEwYmXiVkXoM8=;
	b=B6kxdIIdaX7EhnJZuag0EM6PxtJKNLny0zA0HztqdtRAIWF5m/BIIZZXW/cKLbkTorRP
	 oQYPsb1iVWuBPknLm6Duim5bPADbIUNWbRhUWf/H9XymUprQW6anzlIPjD1TBcb0gUD+Y
	 eeiueTYpYZ/BkT0nvgb0lZWvQ8KCQGov/PbAyjCJNbIrTd9HRR4tWimJr3g5Lz5TAl728
	 lUjH5xAdtg0wboTEsHyVB5HgbEAhDE6Z6d3AFEiO96MGhfZO5waUpOG+oo4+nyAMk9gpD
	 7yburg0OFeOkYhOnlcIINa6MWKaqv2BsIVnXPJ7Tcl6bcn2mAME7fri+sLL30PmlJhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="eh/gNtvG";
	arc=none smtp.remote-ip=91.218.175.193
Received: from mta0.migadu.com (out-193.mta0.migadu.com [91.218.175.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D28B606A334
	for <rcu@vger.kernel.org>; Tue,  8 Dec 2026 11:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D28B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eh/gNtvG
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LsErcvV3lFUE4GxV8FytZCebP62rpN3BaxioKWWgtPM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796731057; v=1; x=1797335857;
 b=eh/gNtvGB89uHVtawiGxVEyK8p+gJG8Rp+YNeRc3jWOTRnO/VO9kiNO4lx+AUBRJEu5w3lz4
 CwJL3MhzCb2rzdqCfWSYfdUelVN3Xz+lC/EUvjUKWmJUMD2bh/INxnZm9+7T6s437kjnK7BE5gG
 mkWoEEYqSZ3OiNeHSA1sTUtI=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b4b2cf6d579925e2;
	Tue, 08 Dec 2026 11:57:37 +0000
X-Mizu-Trace-ID: b4b2cf6d579925e2
X-Migadu-Flow: FLOW_OUT
From: Zqiang <qiang.zhang@linux.dev>
To: paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	urezki@gmail.com,
	boqun@kernel.org
Cc: qiang.zhang@linux.dev,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rcutorture: Wait for in-flight ->deferred_free() before final cb_barrier()
Date: Tue,  8 Dec 2026 19:57:27 +0800
Message-Id: <20261208115727.23565-1-qiang.zhang@linux.dev>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list

The rcu flavor callback that has passed the torture_must_stop_irq()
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
 kernel/rcu/rcutorture.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 68565d2ba6a0..77eb7b0c2b45 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -4730,6 +4730,8 @@ rcu_torture_cleanup(void)
 	if (rcu_torture_can_boost() && rcutor_hp >= 0)
 		cpuhp_remove_state(rcutor_hp);
 
+	if (cur_ops->deferred_free)
+		synchronize_rcu();
 	/*
 	 * Wait for all RCU callbacks to fire, then do torture-type-specific
 	 * cleanup operations.
-- 
2.17.1

