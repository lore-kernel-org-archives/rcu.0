Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203276;
	b=w6Dfrz869pNbcY44OQHVBcOu9LG6nsq4eZYsxZgrr2x21rxZlUYStbCB7AJnaGev3iHL
	 KFXQSwhK916yXMowI2tnyz9cvmweSErqnzdeyGcXUg9kqAYEnWuze09/cK5CQZLhMusNp
	 W2qS23DPl4fFgtKk12nN9HptoPqRLpO3m+nkPA3NNy5Snm5HIhYnlyVAW7YTo8FVas6lh
	 2C/WLAuEs+0vngpzSW6FJy2biVFfVF3ZuBoEjNkc22c1KRsVdxrYV8Us8B3gwgv7q3GC5
	 rJvOqqRZOEAfz19p+C/52vOlh1L/6kbDjA3DU/9+JxsPLuijg0e3tYEgLX2nRoRFfjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203276;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer;
	bh=JqD6kBRkuaZn1aZRAGbWEZpt93xLG9SCPZUjgTNlCUg=;
	b=A7jEfBRWHqxDZUA3ioN7ISoreDL5yKBmmUZj+qp7I8KOpHDp6ZytwFE/vKmItcVAPmwS
	 1/6Qszy92arWELnaTeVpoEeR1OHzTxOiguPSihQAZRJAEde4k9MHPbaaVE5KBkmikYS+Y
	 GfdNDGivAGvsQYjS58CBFVHUB+E9dcrgahiF6en+xd8hpvhIMl1FyrZ4KM7TyQ8wgkMBr
	 EO+QGL0YsmEcCLkDT7fe00sMHA7I7rsXAjNaU0NT8XKHsMQeqfYchRtA/YS3AzWn2MPlJ
	 9asjXGGPezHjsLOf+MauWMYyfEnCcpMwzEq/njD1ehEqSeMRAjM1sOer4SEedDeijlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PLbioTzo;
	arc=none smtp.remote-ip=91.218.175.230
Received: from mta0.migadu.com (out-230.mta0.migadu.com [91.218.175.230])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227CF606A31A
	for <rcu@vger.kernel.org>; Wed,  2 Dec 2026 09:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 227CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PLbioTzo
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DEohXRAksyts0bHi8oCt0FU4W1JWml5usOrK+bJ+Joo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796203274; v=1; x=1796808074;
 b=PLbioTzo3vD6WmSbrces8kSKllXENxm4kN8l/8T15u5Mt/fMW2cP0COyIwgHLjWDeAs7L7sn
 5kQc0zqiusFnsQcUYEvitvIMscAalsifKZx2rBe+/YENOKyYHMQKLT90qhZBOSv7Xx6HbWkmPZz
 qm8l+nFShZn7E6wWPVVacpfc=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c525ab631f7763e6;
	Wed, 02 Dec 2026 09:21:14 +0000
X-Mizu-Trace-ID: c525ab631f7763e6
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
Subject: [PATCH] rcutorture: Remove redundant shutdown-absorb loop in rcu_torture_boost()
Date: Wed,  2 Dec 2026 17:21:07 +0800
Message-Id: <20261202092107.18574-1-qiang.zhang@linux.dev>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list

The cleanup path of rcu_torture_boost() parks the kthread with an
open-coded kthread_should_stop()/torture_shutdown_absorb() wait loop
and then calls torture_kthread_stopping() whose body is that very
same loop, so the identical wait runs twice, this commit therefore
remove redundant open-coded.

Signed-off-by: Zqiang <qiang.zhang@linux.dev>
---
 kernel/rcu/rcutorture.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index d329254de7d8..41b6083434ea 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -1628,10 +1628,6 @@ checkwait:	if (stutter_wait("rcu_torture_boost"))
 
 cleanup:
 	/* Clean up and exit. */
-	while (!kthread_should_stop()) {
-		torture_shutdown_absorb("rcu_torture_boost");
-		schedule_timeout_uninterruptible(HZ / 20);
-	}
 	torture_kthread_stopping("rcu_torture_boost");
 	return 0;
 }
-- 
2.17.1

