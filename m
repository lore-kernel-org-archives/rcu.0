Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869528;
	b=rD4aQZV9Nc0MwzAwaNEH44Abq9CWXqGhSt7V/y5fIL1nMuqXW8r7UB4j/iR2Xo9azJos
	 kehb0qsssSqztgwLaMRLBFsUpkv2/fhPitpGBF8qlsrpP/VAKFGX9XF8TU4S61l/dKJp4
	 Ho/7zBbaRu2He9AeBSf6WjpOOX005s69ReySydyghzpKxGSCAtxilcPOoq1GPEeFVe3sS
	 uXyQ/1GGbeTLpIB7Jr6B/qGY3cNOoswyCFrRaRLiXa0zUpUYKvLvMWzNpGbk534GwY/ve
	 Q4PRRJ07g1SPehk19vf64XMRguXpyMrtP0HphRSA9NNEBLlBCjMVi+HX4V8tFVOIusQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zqCBunntVyEpN/ixC+1DQTG6ROLThVT1UTllIdoAFj4=;
	b=Gs6I9QbmxMcgfF5IFZ93yu3zWExIVbLsOvKgJAbVFRyvxAWrF9vGEDtrH5m1siq0CIKz
	 G8j0IJ/K6Zt9KRg9iSrmLB6OZaYKyTAYpBr+Ws+oQFdN/djGa6gmSH0bRNup0kTKHCiAB
	 G+eUpybsdhe+2SMVk1FYIa9h4VkWs4hEImBTfS55AOqxnhXUrxrZNInbbHbvrteV77QBx
	 RzHmFR3rV25ccr6KVCWfZyB4+5izW9Chvmhj8LK5SXB8JzF5X4TICSKIrlbrNOEo7yJIw
	 VMdKKM6PbnXmZ8q7NPn6QpdKc2A6UtA2eqvx+PSS2zblqM+6ccYUPbt46mmtqoqgdoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2cKGgj5;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508DE606A336
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 16:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508DE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2cKGgj5
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f156ce1844so2279742b3a.1
        for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 08:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869528; x=1798474328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zqCBunntVyEpN/ixC+1DQTG6ROLThVT1UTllIdoAFj4=;
        b=i2cKGgj55O43gcJNYpPtsuQWG75mqdirEMiSLDHJwr3qfprC1LRB6bHy1mI8T1YKhj
         aZWFE6Aqjgu/SzH2Pp0xIsDib45kwApZNoSy3me0kagCyymlPrJ4Enb/fp1ZKqm875Ut
         hf1ZncmcyksCYSYPU96sKuD4fyhMic6NXHU/lTGwK0LWPLp00W0FwBgobzagZl16pVtZ
         wHbT6I0dCvlwx8eUD/fIWD5o0r0OZfH4qXa5RJo/11Cd9EM5SeYs+sKh6pmd4LTuAu/D
         FoReVCRSBmW9JBMsOaDw2xcuT3wtZco1hJApJG4oVSBoPOoSxc/5q8Jnq2i1mbwI2miU
         SoTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869528; x=1798474328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zqCBunntVyEpN/ixC+1DQTG6ROLThVT1UTllIdoAFj4=;
        b=2w4oXzkRqn1nmLmua5KGsjoR0ss3wZWl0/MAMeWbNO7V0KrJod8dM8DUHbxjvnv5EM
         OHMo0U4y5IavGeGuiqI92ytGgvNS9OYhKHX4RitLuKAxBMCDBOm3EcD44qsqRN9cYbt+
         ue9mBwfYaj8iI2DdApIqlcHVbuJz+4gnFChGyaFN2/+DTxN/noEclTN//TDsEZcVdw+K
         PXa/kwDtVnAWZYvIL8IRSr9uWKD5yIWm0IvpRYZzuEi1l9F2HnqoqfCu0z2RAE+Fqs9C
         9+b75MORX012OI5GCx0dYKdzRSe4vgpcSWpVVdT65sIuueQ2oalcTgOqG6t3r42MRvsh
         2N+A==
X-Forwarded-Encrypted: i=1; AL+hErG9n10DUdr3yamW+wLtn18XWc9/sYgfzyQWW5kEaWAkmNry8ZClXOagNJaHKPyRS4FBpFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3AcXsi+GED7yfMSU2ZtZZQNaEE7zW0ijEG7fK1QTESL/3EYb1
	kY0W3+T/J9LPFo+Pr2GSxVwQGK9oY61D7dE6bxdLa6C4Zp9UvYGHl64OyejAj1ZgHBY=
X-Gm-Gg: AZFdTZd6VkehwhcNjK6ZOgAy2EGUz6PUAd8CZSErl8DqJ6wyg/i098IQSL1dW+5uboD
	9XHkSIIrNZhAxw2FJFM/pY5l/pQhhP1oKUP3cWiEvmjkkHSRmp5unIP7UUROnT1NmLuMERNfL8s
	DyuWVIFHkn/l69MRbYmbz35axmQZhOlK0KAk46rK3V5w3fEaEROju84cgiOKiF1yUHdgWV2e8x2
	lztV3vfuuwvnXK8XnHS6XE/9FLxYtF56BdAPRl40dPEWy3mqhovH8RvrIx+Hd5bgdQl/Lr/fnEi
	7/f994xiQeeQMtzjnmOdPWUSxcyquP+RNwV6ntjzxY09riqeAG1364lHD21swj3niCTVbZ/hbo8
	/qRl1dBl9+mZ1acAiadXTidkMYIt0eNYSglteDmDKpFM7Vqt+ZiQI/BV6kU6VqNPOVVkWGKtk3F
	kXaAmo39BUPR2dxJSivie5r8y4kaTY2cj+QyNz/QocMIssUCiTsDO5Gc4JYx6JKRxvd3PZcp+7B
	rYTurLnhJit5kp3LLEqRcrnZzj/uBl9kdo6wWR9bJH7luSjDDxN1m56rXc98Ws/CLPOMIp0QcnZ
	4dJ+e1QqDekMuzlEiqRU36Qi6xiTlYTln1VFNaFQs7j9Nch1AayfPuOXaKXqPC3LS85f4AwlVhT
	aTzDWq3HoVdldrUs09E6zRQeyby7cxGHqku26c7t0LJcvwynngdRfcitwN7IVzcpp+gbzBwfq3/
	TuXMvHY01nEkT2uoZsNX1bjQXnHcZbIR2O63Q+2Sd+oFz2/8nhXTw5l+vT7MfrMQ==
X-Received: by 2002:aa7:88c1:0:b0:8e0:a101:9fe5 with SMTP id d2e1a72fcca58-8f2460e8556mr5742012b3a.14.1797869527627;
        Mon, 21 Dec 2026 08:12:07 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:12:07 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 5/9] hazptrtorture: Require a completed writer synchronization
Date: Tue, 22 Dec 2026 00:11:19 +0800
Message-ID: <20261221161123.1111643-6-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221161123.1111643-1-kunwu.chan@gmail.com>
References: <20261221161123.1111643-1-kunwu.chan@gmail.com>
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

A one-second writer-only run reported SUCCESS after publishing
just one object.  The first publication has no old object to wait
for, so the writer never called ->sync().

Record whether ->sync() returned at least once.  After stopping
the writer, fail the test if a writer was enabled but completed
no waits.  This also covers writer-only runs.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/hazptrtorture.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/rcu/hazptrtorture.c b/kernel/rcu/hazptrtorture.c
index 09d2910512f9..1c145257b477 100644
--- a/kernel/rcu/hazptrtorture.c
+++ b/kernel/rcu/hazptrtorture.c
@@ -58,6 +58,7 @@ MODULE_PARM_DESC(torture_type, "Type of hazard pointers to torture (hazptr, ...)
 
 static int nrealreaders;
 static struct task_struct *writer_task;
+static bool writer_did_sync;
 static struct task_struct *preempt_task;
 static struct task_struct **reader_tasks;
 static struct task_struct *do_pending_task;
@@ -340,6 +341,7 @@ hazptr_torture_writer(void *arg)
 
 			hazptr_torture_writer_state = HTWS_SYNC;
 			cur_ops->sync((void *)old_rp);
+			writer_did_sync = true;
 			hazptr_torture_pipe_update(old_rp);
 		}
 
@@ -824,6 +826,12 @@ hazptr_torture_cleanup(void)
 		cur_ops->cleanup();
 
 	hazptr_torture_stats_print();  /* -After- the stats thread is stopped! */
+	if (nwriters && !atomic_read(&n_hazptr_torture_error)) {
+		if (!writer_did_sync) {
+			TOROUT_STRING("writer completed no synchronization");
+			atomic_inc(&n_hazptr_torture_error);
+		}
+	}
 	if (atomic_read(&n_hazptr_torture_error))
 		hazptr_torture_print_module_parms(cur_ops, "End of test: FAILURE");
 	else if (torture_onoff_failures())
@@ -881,6 +889,7 @@ static int __init hazptr_torture_init(void)
 
 	hazptr_torture_current = NULL;
 	hazptr_torture_current_version = 0;
+	writer_did_sync = false;
 	atomic_set(&n_hazptr_torture_alloc, 0);
 	atomic_set(&n_hazptr_torture_alloc_fail, 0);
 	atomic_set(&n_hazptr_torture_free, 0);
-- 
2.43.0

