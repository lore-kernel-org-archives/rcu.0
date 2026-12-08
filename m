Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741077;
	b=oLtJ9Wq548vupxfw4tAVhjT6VTn8KWtMQdTvioozX2zCj8Md2RkCVDKI8u7V5MFwTGCj
	 2+FIr4v3Xjw99fiScr2oLvtAX/HQ3bd2kv5cQtqpY1OySa8BZib9EO5nmJ/iaK0A1Er0d
	 zGzxmZIM+drHY4Q1XdrgHzczOLTGXvKJk3gjiYmFwNgKBEUxCMnhmrI8Ykc2i8UfFZDVL
	 lz2zk+20xY/4puCs38Ly3mNdS/kBLka9lU5GDRYlX1aQbLjjbCSzMeYwblHQwF1VdGtMW
	 MRV/YPwiCOl3BW3GYffAeHgmOo6oY1fj3IrfK3DIZAgFdZANBu8EjoU7NN7wzRiEeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741077;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Scanned-By;
	bh=0gRmCUmdTIMfNFMkEEEwLDSpa1B7XXSDmdi8vTLX/iw=;
	b=BC6Z1CfAgUC7dyyLmGoTDIvoXPaH73g7dTtsHKmbz3DCu1WV39MFttN4ubT6DMYWSRH/
	 zef+ed5oR1KtpeUGddy+jSbgsaQXlMlwskfBiwLwLjF0AHzlrxK8K4l7eYo0zoHPLH7kB
	 T/EiXmP9VRDWqg3oK3tK5QwTFsIsTJ4a+OwaWJJHRjrpPj36oMPmxCUXwHGQP7iFnQVQa
	 +QSeZsnToPdgejMFSuo4xpSRwxBAr3aziz5CR94agvRrPvsfxyWAMwefCZGrkImq6Pkjm
	 Gk/FYjWO7mOBrZ/QrafAmHO5Xg9CaDacUelwniiR7e0GhZKKVKr/GkseJR2F49hoC2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SezotP6z;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EAA606A31D
	for <rcu@vger.kernel.org>; Tue,  8 Dec 2026 14:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0EAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SezotP6z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796741075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=0gRmCUmdTIMfNFMkEEEwLDSpa1B7XXSDmdi8vTLX/iw=;
	b=SezotP6zQEEb2X8a43+D9fa+oHoCJq8AlRIO/fkqCZy2A+0PpzEzqmW3zuEv0BrdSmRJNG
	+keARzZdWLpdrg02OWZx1gwe/qYpefPoeord3LKJdNU3JzcwIoCjLZCUsk+nCPAvn/hN6l
	1bpnmfTYVRxBaReMLBs6bFf/namrGc0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-533-bHRohDvmPV2DgJ-fwi6Pvg-1; Tue,
 8 Dec 2026 14:44:32 +0000
X-MC-Unique: bHRohDvmPV2DgJ-fwi6Pvg-1
X-Mimecast-MFC-AGG-ID: bHRohDvmPV2DgJ-fwi6Pvg_1796741071
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 17B6618A5DA0;
	Tue,  8 Dec 2026 14:44:31 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 1DB17195608B;
	Tue,  8 Dec 2026 14:44:28 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Tue,  8 Dec 2026 15:44:30 +0100 (CET)
Date: Tue, 8 Dec 2026 15:44:27 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>
Cc: rcu@vger.kernel.org
Subject: [PATCH] rculist: avoid redundant READ_ONCE() in list_*_or_null_rcu()
Message-ID: <axgXy2uHS0vmLqwj@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

list_first_or_null_rcu() and list_next_or_null_rcu() already load
__next via READ_ONCE(__ptr->next), then pass this local variable
to list_entry_rcu() which does another READ_ONCE(__next).

The 2nd READ_ONCE() buys nothing and actually forces the compiler to
generate unnecessary code. Change them to use list_entry() instead.

For example,

	void *test(struct list_head *ptr)
	{
		return list_first_or_null_rcu(ptr, struct task_struct, thread_node);
	}

before this change compiles to:

		pushq	%rcx
		movq	(%rdi), %rdx
		xorl	%eax, %eax
		movq	%rdx, (%rsp)
		cmpq	%rdx, %rdi
		je	.L1167
		movq	(%rsp), %rax
		subq	$1440, %rax
	.L1167:
		popq	%rdx
		ret

after:

		movq	(%rdi), %rdx
		cmpq	%rdx, %rdi
		leaq	-1440(%rdx), %rax
		movl	$0, %edx
		cmove	%rdx, %rax
		ret

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 include/linux/rculist.h | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/include/linux/rculist.h b/include/linux/rculist.h
index e3bc44225692..18bd07feaae3 100644
--- a/include/linux/rculist.h
+++ b/include/linux/rculist.h
@@ -437,7 +437,7 @@ static inline void list_splice_tail_init_rcu(struct list_head *list,
 ({ \
 	struct list_head *__ptr = (ptr); \
 	struct list_head *__next = READ_ONCE(__ptr->next); \
-	likely(__ptr != __next) ? list_entry_rcu(__next, type, member) : NULL; \
+	likely(__ptr != __next) ? list_entry(__next, type, member) : NULL; \
 })
 
 /**
@@ -457,8 +457,7 @@ static inline void list_splice_tail_init_rcu(struct list_head *list,
 	struct list_head *__head = (head); \
 	struct list_head *__ptr = (ptr); \
 	struct list_head *__next = READ_ONCE(__ptr->next); \
-	likely(__next != __head) ? list_entry_rcu(__next, type, \
-						  member) : NULL; \
+	likely(__next != __head) ? list_entry(__next, type, member) : NULL; \
 })
 
 /**
-- 
2.55.0


