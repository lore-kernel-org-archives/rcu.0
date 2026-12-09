Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829501;
	b=YphyeTNs3gkLbKMQWaQpPn3n24y2UF7xeq3/SmlUBL9fzP3f5PXa3NcbBEGJqia3tqlj
	 4e4/YIgsoubGx2ibF3wEpPI82T/NMPKm2eNBqcx26kS+5LlNlkVEeuOq9kleDaUmSmCcr
	 se/0bOfe8kOIPEjvPcamEKLbPrBbOQNzNSdJhoHNLYmvM+kZ1vAle43na/t8kHK4iYDSY
	 tOFRH2XDmKppLnlvkP2aoKF37fR3fMWV3Vc4QsmmmK/a84oFs0hi7Iz4u1J4wVsaRFH3w
	 QwSHN/6QgfEtw96ojx0eX196YoU5Z63IBv3mvS4zzzJfZWCWVO3JRde84CaxCT/ZtnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829501;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=aP/TVSiWCrOOL2uptjqX3C/S4XGgGq/iNNEiRiGe97E=;
	b=PwERVTY8+V4t+vrcS9g7pP/xgihk1F/sU50u5QTPCzwRFiaWP51x4H5NYGEt8/QPVTfP
	 CF1ibn6pnuwCBZrfuAZg1+ENVnF7//e++i2CL3db2dp9EGvj/m+y9fNOE3Ming0ingILO
	 xGut6nYC2sly0yzI6dHZj9zAcdEi1qlZr506PRtL5sddJYFN0FXYyxreylz0GoGQ7xwun
	 B/MsY1xU209jTPiI6ZX9p+4I7RkmEOV1GidRPpHYk7xzmGxxIz4YPEj/KzaZMMwlYMZpi
	 EbreCYhU4dO0qQ+sdwEpQ3OIfmv4Js2FS1+pgsyg8LpA7S4i78CG8jueHguiN75Pj5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JHWjVlZ9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C54606A338
	for <rcu@vger.kernel.org>; Wed,  9 Dec 2026 15:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C54606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JHWjVlZ9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796829499;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aP/TVSiWCrOOL2uptjqX3C/S4XGgGq/iNNEiRiGe97E=;
	b=JHWjVlZ91Z397lRU+kZNDKM5J4+uMbG0cCQgvBPFfLvBH6UApynSrye4u9e1sfYbb1rzxl
	N3aB5ETR47zVXeCrweodjwH/QMfo9WFJ5n21CaOLyJrG1cpM044pWWT0/ZnnRcC06niPdC
	jVQJiutur8BCRHE/Cq7f8EINKUW2DUA=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-479-tDU0MH8TMEmDuNOJeoOyUQ-1; Wed,
 9 Dec 2026 15:18:14 +0000
X-MC-Unique: tDU0MH8TMEmDuNOJeoOyUQ-1
X-Mimecast-MFC-AGG-ID: tDU0MH8TMEmDuNOJeoOyUQ_1796829483
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 73D261808951;
	Wed,  9 Dec 2026 15:18:03 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 65622195606E;
	Wed,  9 Dec 2026 15:18:01 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Wed,  9 Dec 2026 16:18:03 +0100 (CET)
Date: Wed, 9 Dec 2026 16:18:00 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>,
	"Paul E. McKenney" <paulmck@kernel.org>, Tejun Heo <tj@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, rcu@vger.kernel.org
Subject: [PATCH 3/3] Revert "signal: fix lockup in complete_signal() racing
 with mt exec"
Message-ID: <axlxKBRCN3uvuhxj@redhat.com>
References: <axlw_LXTGRZynZLK@redhat.com>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axlw_LXTGRZynZLK@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

This reverts commit bcf94025ade670a86ed9876d61fb0864a1aaa9fc.

list_next_entry_circular() replaced next_thread() in complete_signal()
to make a simple fix for -stable, but it looks confusing and doesn't
match the ->curr_target update in __exit_signal().

Now that next_thread() uses list_next_entry_circular_rcu(), we can
drop this hack; complete_signal() can use next_thread() again.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 kernel/signal.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/signal.c b/kernel/signal.c
index ac05dd4a50ca..dd770e68faee 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -991,8 +991,7 @@ static void complete_signal(int sig, struct task_struct *p, enum pid_type type)
 		 */
 		t = signal->curr_target;
 		while (!wants_signal(sig, t)) {
-			t = list_next_entry_circular(t, &signal->thread_head,
-							thread_node);
+			t = next_thread(t);
 			if (t == signal->curr_target)
 				/*
 				 * No thread needs to be woken.
-- 
2.55.0


