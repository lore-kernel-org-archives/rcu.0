Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403559;
	b=zru4AhWKmE6P9Yjmhl6NleuXhc0nVe4bHPR6oXy+MSHNQnPx3uz34atPCQlwzP9miDY5
	 E40t4yNip8RMAWVA2D0nK36Zk9k8k1PpCYjPAvenmGHrf3So3fkbOpFY9AI5yT8h1NOri
	 7Vaff+sY8HJH/QoqeqyrR1TQp57EHPIIvpAtDkeADnnQdRDLPQb/kUY2CkHUmbe83Ow91
	 chz0MdZarWoX8Gk/GeyEZ3g5la9JQBPcMZ10o6A7fW2XOkqy5d059lUNQEusP1/SaTVCn
	 WMBl6t0W/fVra2H7+3+9uTClI0B/DbZ+wegWeSTCRNRXkshDmFXILRg0JX1YqILcUcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403559;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WXlNHYSkxYs+PorH3r5xPvkllE2H0CbnK3bdsKeJGaA=;
	b=VxZTaj19yK7QMo5l1Rmqvy8+58YxT5V3XrmzWEVZVCbEqpOD/8oSA7PrFElSRnFAhBqf
	 pREbYO02a0eFKyiBtaTo7haDuggLUvcy/DkAKmrxNcbPzW1/0znmtg3iyxORX08ZpI0Qf
	 oUTNrsf31oD4vkW1EhlLDqGpG1RKzBDDXsNYpZx50fl7j/z6WUjIrTOVNxytyPnWwEaM9
	 W807OAEo8lngqRaMUgn8D07S6+Ia0B+b69im/DaLKax71Ny+PkpVQ1zV202q69Xtwis0k
	 CF4FZXOhXcqueqFoS4MpF0owOrDydqGoDHz8Vv2A/YJpSlRS46BrcaqUiA+YHu59X5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=b9b8i+D1;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4027606A323;
	Sun, 27 Dec 2026 20:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4027606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=b9b8i+D1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1798403551;
	bh=WXlNHYSkxYs+PorH3r5xPvkllE2H0CbnK3bdsKeJGaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=b9b8i+D1Y8VU4QMFic1LD7xwQ8ZM2xuzeArLqVgpOZD6I8LwzTApLNXMX8IUTXRCS
	 OqiX9uAXNDNIxSGmHuachzdgwbeaZeBWy/HONFrYr57Kd23j+QOEGFSjcjPjUUh/eK
	 XbKFORTQ/sAEBCD1Xv9KiB+N1T+GbY56cDZVpOOeJQvW0YlbZ+Qe7oF8PeZiJLxxsE
	 ZntTrmY9nQDGV+0btBrvJa28Mc9GWhHUydZ/vZJeML6/+8/W6R4ZmXMWWfIl/KQwj0
	 fN8z7UNwnSp5kmrlAfc9TnD/GRKqAlz57qxZ5LsAfrLJxXg0tm1jmctwrBg8cTbW6f
	 6lhs+RTQ3l1eQ==
Received: from thinkos.internal.efficios.com (unknown [146.71.12.245])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jyB3g2J5gzlZb;
	Sun, 27 Dec 2026 15:32:31 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alan Stern <stern@rowland.harvard.edu>,
	Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>,
	lkmm@lists.linux.dev,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Christian Brauner <brauner@kernel.org>
Subject: [RFC PATCH 4/4] rculist: Fix the ->prev updates for the readers of list_bidir_prev_rcu()
Date: Sun, 27 Dec 2026 15:32:26 -0500
Message-ID: <3dc1b00bd0df82a19e5469656e4ceb00fa1b1eee.1798403086.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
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

The readers using list_bidir_prev_rcu() load the ->prev pointer of an entry
without a lock. But list_add_rcu(), list_bidir_del_rcu() and
__list_splice_rcu() set it with a plain store. The compiler is allowed to
split this store, and the reader would then follow an invalid pointer.

__list_splice_rcu() also sets it before rcu_assign_pointer(). Such a reader
can then see the spliced entries before their initialization.

Use WRITE_ONCE() for these stores. In __list_splice_rcu(), do it after
rcu_assign_pointer(), as in list_add_rcu(). rcu_assign_pointer() then
orders the initialization of the entries before it. On arm64 and parisc,
this order needs the new barrier in rcu_assign_pointer().

This was found by reading the code. The only user of list_bidir_prev_rcu()
is the namespace tree. It does not splice lists.

Fixes: 67d676bb135c ("rculist: add list_bidir_{del,prev}_rcu()")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/rculist.h | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/include/linux/rculist.h b/include/linux/rculist.h
index e3bc442256922..ff03265e7a612 100644
--- a/include/linux/rculist.h
+++ b/include/linux/rculist.h
@@ -103,7 +103,7 @@ static inline void __list_add_rcu(struct list_head *new,
 	new->next = next;
 	new->prev = prev;
 	rcu_assign_pointer(list_next_rcu(prev), new);
-	next->prev = new;
+	WRITE_ONCE(next->prev, new);
 }
 
 /**
@@ -209,7 +209,14 @@ static inline void list_del_rcu(struct list_head *entry)
  */
 static inline void list_bidir_del_rcu(struct list_head *entry)
 {
-	__list_del_entry(entry);
+	struct list_head *prev = entry->prev;
+	struct list_head *next = entry->next;
+
+	if (!__list_del_entry_valid(entry))
+		return;
+
+	WRITE_ONCE(next->prev, prev);
+	WRITE_ONCE(prev->next, next);
 }
 
 /**
@@ -270,8 +277,8 @@ static inline void __list_splice_rcu(struct list_head *list,
 
 	last->next = next;
 	first->prev = prev;
-	next->prev = last;
 	rcu_assign_pointer(list_next_rcu(prev), first);
+	WRITE_ONCE(next->prev, last);
 }
 
 /**
-- 
2.47.3

