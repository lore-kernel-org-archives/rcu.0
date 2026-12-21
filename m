Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864921;
	b=L7ZuxtmzTeVD8EU8hotqhhse7bLbf1bnN7oPGumc7RIubdBG+f61hXzQ6ftPWLANZHQ+
	 +lSTNsJi6suydsKWRFxwvuC57AoxsLhODKCwSBHQCsq+HOFYGeEBgz3Lif0LcxAXCq2OP
	 lj/4Sl/2i6FROVkSiZzISiuGDzY90Vtfjr1H2fRkFOXLyh4apY5cOLNe2xen7T+XeSEG8
	 fQD+CRPUjlQd5PPkLsrvI8ODMrgFCNqafHelwvpwXaRyeSvLByvyn0pRW2ARUTywLzngf
	 g54HaWXBQiFUXLIgsPwVhfKE9zZ59WuRlWnXAr57C5vXQP8cszlnbEZoYWVmJbtUzUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=so/TZcheyfvuGfwJMsL3UK3Olnc0KkwXg/zxuCkenmo=;
	b=Hj1284u1+F1VGDV5c0ab/ur+8zSnEuy5XMhPHlxTOR+HF1/OicMWFW2/Pf2kzyoYFq6k
	 KPxNbN+kMOXPpp1ptvt+qpLl2fiOGzMhfEaRp5QiXmYGsgysHABilEmZp+BwPhgulDmxY
	 yeHUz+H+f9RF1RjOeO0TT6Ucw/har5cGLScQGrYyjRBq8MomSD5t7kDRBUqRT0Vo2vL+n
	 kDpm8aIHSi/qmwQV569AdSvyvNHV/6tPH6fgs3nz/SEyXcuMSi1FtXETXaYksKRkTCbZg
	 89zBcR6teI9uj4AenZC2l4FLJW1M2cCjyuEo0GG/ORFPCs7OCwgC5oAxrRprNmDaZ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6tTf5jv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5422F606A31A
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 14:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6tTf5jv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D07A71F000D9;
	Mon, 21 Dec 2026 14:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864921;
	bh=so/TZcheyfvuGfwJMsL3UK3Olnc0KkwXg/zxuCkenmo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b6tTf5jvRiEM80mXjDZP6KQdrP9YVEPBw9ITa1ej4Kz0QSy36UPcqAqJhinLq5EVz
	 /F4C4J0DvN+q+LQISxyxcOSblszHAxghiF/SJTuLxinEkwP6htHJ/mQtW/BWYxhT/r
	 JnLCBNx6mbL+SVNcs1NXdnJFjrVu3LQz3cM+NWo3RPlkZmxI2Oc/yOW4gZf2uzLl2a
	 rM5DxA21KQKXGha9mPoelehTLE4CpDCp5c7+KeXazKp5lM5Kx72cI8Am8IZLvTNH1z
	 nRLqaJ1cK3dtgFWi4YRN22oUsEsF/5AGBvDTprYUCrC0eTjdS2w1v1762g/iGTWDOi
	 B4xPxXXSl5tug==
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
Subject: [PATCH 2/2] rcutorture: Test duplicate callbacks with interrupts disabled
Date: Mon, 21 Dec 2026 06:54:41 -0800
Message-ID: <20261221145459.1796926-3-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261221145459.1796926-1-puranjay@kernel.org>
References: <20261221145459.1796926-1-puranjay@kernel.org>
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

The object_debug test registers its duplicates with interrupts enabled,
so it never reaches the deferred call_rcu() path, where a duplicate used
to corrupt the callback lists before debug objects could catch it.

Repeat it with interrupts disabled, duplicating both a callback that is
still deferred and one that is already queued, and fail the test unless
the callbacks that were not duplicated are invoked.  Without the
previous commit, Tree RCU warns in rcu_do_batch() and cb_barrier()
hangs.

Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
---
 kernel/rcu/rcutorture.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 5ac7f8748f3cb..c926ad5b6b2b2 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -4579,6 +4579,13 @@ static void rcu_torture_leak_cb(struct rcu_head *rhp)
 {
 }
 
+static atomic_t rcu_torture_dup_ok;
+
+static void rcu_torture_dup_ok_cb(struct rcu_head *rhp)
+{
+	atomic_inc(&rcu_torture_dup_ok);
+}
+
 static void rcu_torture_err_cb(struct rcu_head *rhp)
 {
 	/*
@@ -4602,6 +4609,8 @@ static void rcu_test_debug_objects(void)
 {
 	struct rcu_head rh1;
 	struct rcu_head rh2;
+	struct rcu_head rh3;
+	struct rcu_head rh4;
 	int idx;
 
 	if (!IS_ENABLED(CONFIG_DEBUG_OBJECTS_RCU_HEAD)) {
@@ -4624,6 +4633,8 @@ static void rcu_test_debug_objects(void)
 
 	init_rcu_head_on_stack(&rh1);
 	init_rcu_head_on_stack(&rh2);
+	init_rcu_head_on_stack(&rh3);
+	init_rcu_head_on_stack(&rh4);
 	pr_alert("%s: WARN: Duplicate call_%s() test starting.\n", KBUILD_MODNAME, cur_ops->name);
 
 	/* Try to queue the rh2 pair of callbacks for the same grace period. */
@@ -4639,9 +4650,36 @@ static void rcu_test_debug_objects(void)
 
 	/* Wait for them all to get done so we can safely return. */
 	cur_ops->cb_barrier();
+
+	/*
+	 * Repeat with interrupts disabled, which defers the call_rcu() and
+	 * call_srcu() registrations, and check that the duplicates did not
+	 * lose rh1 or rh4.
+	 */
+	atomic_set(&rcu_torture_dup_ok, 0);
+	idx = cur_ops->readlock();
+	local_irq_disable();
+	cur_ops->call(&rh1, rcu_torture_dup_ok_cb);
+	cur_ops->call(&rh2, rcu_torture_leak_cb);
+	cur_ops->call(&rh2, rcu_torture_err_cb); /* Duplicate callback. */
+	local_irq_enable();
+	cur_ops->call(&rh3, rcu_torture_leak_cb);
+	cur_ops->call(&rh4, rcu_torture_dup_ok_cb);
+	local_irq_disable();
+	cur_ops->call(&rh3, rcu_torture_err_cb); /* Duplicate of a queued callback. */
+	local_irq_enable();
+	cur_ops->readunlock(idx);
+	cur_ops->cb_barrier();
+	if (atomic_read(&rcu_torture_dup_ok) != 2) {
+		pr_alert("%s: %d of 2 non-duplicate callbacks invoked.\n",
+			 KBUILD_MODNAME, atomic_read(&rcu_torture_dup_ok));
+		atomic_inc(&n_rcu_torture_error);
+	}
 	pr_alert("%s: WARN: Duplicate call_%s() test complete.\n", KBUILD_MODNAME, cur_ops->name);
 	destroy_rcu_head_on_stack(&rh1);
 	destroy_rcu_head_on_stack(&rh2);
+	destroy_rcu_head_on_stack(&rh3);
+	destroy_rcu_head_on_stack(&rh4);
 	kfree(rhp);
 }
 
-- 
2.53.1-Meta

