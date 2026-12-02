Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203257;
	b=oPujjsMMsRv7nWpGnJuhXSzKbmRJukXn8IgIYYW0aXNKdLcgDnGwn0QujEHyguS1++B1
	 G8KzeMSItES/vPm7jYE0eT6y65byXXHmrH1Nzd9f+BKbnSgfGzbDC7i1voVbZOy5hBFmz
	 OHRF3gHTXakIOSAx1/8KH5tZK9dVOoAYnzrCQ1pb2yCbZ78kmMJ8wSqJVyxjtsQ5Y8QCm
	 DxzPHIgsi+CW8ICMdX1bugsWMU1j7MuCd8kpKRzc/JYwt+4U/g6S7uW2AYvW5VO9srUHG
	 D+I/ouW58O/9HAkkE8FmkbXUDbae2mBCEuLTEpL59FIIfC5Z+KyQgFNHuDlrvXOWd6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203257;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer;
	bh=UIhOEzG+xygD+1WqDsrMOV7aaq71Ud/KHzQtixI6maE=;
	b=vfIljVhP9nFV2cAY/N+yv4qZHK9LsIZV/MCAvnlTZNcSckio/fkANGTWLAWGAvPP3tVt
	 pkCe/fqSHon3vPyxqaJfXg0nwOm/KYi1vwfIqD/4+ItMiur561JTi/YNtxQYOkfqmmfBT
	 MvQLmhlA528/pkczm64vgEpU1p6rIXUsIxT9msoYIxFnvxHiFgBhcZokhfuobg6BXR1NK
	 A9FzJGH0Uh25syANgFdNQeA7+p1WK2ZV9+FVmxrmD1Dc4okMJ1ODScY7HisZq364z+nYa
	 pnUsZdz8rUPS2mc98aws+jZxiSc3YK/CIUt2NZzR1uGwcWATFmnJkMqR+t5aWmvAnZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WAXOXYFp;
	arc=none smtp.remote-ip=95.215.58.153
Received: from mta1.migadu.com (out-153.mta1.migadu.com [95.215.58.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B772606A322
	for <rcu@vger.kernel.org>; Wed,  2 Dec 2026 09:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B772606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WAXOXYFp
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=whDvUrFkcSsGzHxagXHO1MznOuXRme0v52U+06KcQ9w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796203254; v=1; x=1796808054;
 b=WAXOXYFpmUX3HdSK18nM4kBy2OqrGTHfxyJa4+Gw1DLndn6sckEY4tcfi7dPORs3aNfrcZ/q
 P29Q6SElc/hC/bhriri9JrrUybpoZZMzOPOlW9PZpywJeNjvaubfk3C9xXu7LNAXZaEktf0e8T6
 QNPlaTM3T/P2DZj9uvMaAnNs=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2bd6105afcade230;
	Wed, 02 Dec 2026 09:20:54 +0000
X-Mizu-Trace-ID: 2bd6105afcade230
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
Subject: [PATCH] rcuscale: Make kfree_scale_thread() exit through torture_kthread_stopping()
Date: Wed,  2 Dec 2026 17:20:47 +0800
Message-Id: <20261202092047.18137-1-qiang.zhang@linux.dev>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list

The kzalloc_objs() failed returning -ENOMEM lets the kthread exit on its
own, so it's task_struct is auto-reaped while kfree_reader_tasks[] still
holds a stale, unrefcounted pointer to it. the cleanup path then calls
kthread_stop() on that pointer, dereferencing freed memory.

This commit route the failure through torture_kthread_stopping() instead,
so the kthread only exits in response to kthread_stop().

Signed-off-by: Zqiang <qiang.zhang@linux.dev>
---
 kernel/rcu/rcuscale.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/rcu/rcuscale.c b/kernel/rcu/rcuscale.c
index 687249d686a5..681f08e644cc 100644
--- a/kernel/rcu/rcuscale.c
+++ b/kernel/rcu/rcuscale.c
@@ -801,6 +801,7 @@ static int
 kfree_scale_thread(void *arg)
 {
 	int i, loop = 0;
+	int firsterr = 0;
 	long me = (long)arg;
 	struct kfree_obj *alloc_ptr;
 	u64 start_time, end_time;
@@ -831,8 +832,11 @@ kfree_scale_thread(void *arg)
 
 		for (i = 0; i < kfree_alloc_num; i++) {
 			alloc_ptr = kzalloc_objs(struct kfree_obj, kfree_mult);
-			if (!alloc_ptr)
-				return -ENOMEM;
+			if (!alloc_ptr) {
+				SCALEOUT_ERRSTRING("out of memory");
+				firsterr = -ENOMEM;
+				goto out;
+			}
 
 			if (kfree_by_call_rcu) {
 				call_rcu(&(alloc_ptr->rh), kfree_call_rcu);
@@ -874,8 +878,9 @@ kfree_scale_thread(void *arg)
 		}
 	}
 
+out:
 	torture_kthread_stopping("kfree_scale_thread");
-	return 0;
+	return firsterr;
 }
 
 static void
-- 
2.17.1

