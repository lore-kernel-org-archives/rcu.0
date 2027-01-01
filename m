Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827810;
	b=riYw696qU1bJfeS1c+vUokxm4toclVg5nh8yObORV9XIj/h9osmXZimZle8GX8o+EF+e
	 POXsRkhx/qkWhAHmyPMyfindiiz8SWkTBTdmb3UyiFMILccVA+zrBT3hhXQYuGLlegfl1
	 IJ6EtECZefmvocvorV6YMuccnWWpctifcmF3iTs3ChRaD36EKEajFjrsA05GeujoqCEnF
	 bPYT+FdGkSj8ORJOi+eAOOHfO/vMTFhNO5NXS74ZthFUEHiGSyms9cAiHQbkYEFtQw3BU
	 4ZRIECkpYlfwx6fy0rsdj8ErnI6zB2IU1YywYnGbJoZyciwITbex5BDY+otwaAaqTIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FpJvBIvW3eHaVTPFj+iwW4VcLgr4PqFdF3JpVxm6cbM=;
	b=LJFvmPCu1VGgmqMrShqOeX+X/9woPjFts9dkDXwLdA3l5QdkyvHA2EUOB+sqaBHg1PNU
	 QQF19nCMUjKydMwKxpRNy6Iqaq0pDVzwO6Cn5A0s512U+QIQUSMriFmqBEgdX/L6lTLow
	 HeGtZ4aJPIUwviFmZbLfTIjrkbZJYOCW1jOeYQIVuKptGlMNuW5B7mWowLxg4yyWcvQkj
	 gia02Mlxe138Be6jJipxFYqRKOmzAE249Wil8O1P8d04OVfAvYC1q65NCyIRVcoYfDBRV
	 oZ+t2z3y+F5HrgDmnMZBAgIV5X4LOcvl/HwPcYrDyjkZ+VHlVNhQEUOIRB9ttJUv4gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qckBNlaH;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C84606A687
	for <rcu@vger.kernel.org>; Fri,  1 Jan 2027 18:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C84606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qckBNlaH
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab8092b33so13408522eec.1
        for <rcu@vger.kernel.org>; Fri, 01 Jan 2027 10:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827809; x=1799432609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FpJvBIvW3eHaVTPFj+iwW4VcLgr4PqFdF3JpVxm6cbM=;
        b=qckBNlaHu3IHxfsWAvEsskGylVLixjGh2mu50z9FNLONZqT/aZfG3dde56yT0rbyPn
         nwTC0tZwvROrf3GPmJKzPUMsgFQwSyPmBkgtHJW3xlGgb0pjrtQIRxvuHAbTX/WkFyhL
         Jp0oMrbIovqPZlsNL6Ea4IyEXqGkJSc/7WMjgdXRLMbN10If4bFoeXBE8QjVxmfEYuAU
         BaibgWiw+v8+5rBdg1QEmMmXy6e/3mG2krhpkazLea64FTrc59HGG44OQH06cmhaGgi9
         7uo9mVvL/t+e7Fg7YMhuA5cekR8qLzp4pBPE2k/64PiZEl51SLyvHbxCxJeHgLJRNrL1
         sBfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827809; x=1799432609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FpJvBIvW3eHaVTPFj+iwW4VcLgr4PqFdF3JpVxm6cbM=;
        b=Yw0eI9gCXLBXh3qO6vhq1jG3Gvl4U4NmWJUyEXWpUYzcSAw7XeAOQWeeyylX/lc1w2
         F2ts+2OuuBBF9xg8d7X2zlOuf0qmovXbnEjTRxK4xCZaAg7Q+/uAgmVO03capbMAaCgQ
         PzOwzCsvoW6TgmQlPusqv/sVIDOEIEN54swXoO1gGIRKyKQ6eMs/KlT1Wva19MA0Tirk
         33gU+wLesFuRLyG9SEplfO5CO6Ue6jwpTqRawneiWRscaqiU5kr5GO9ku7hAHoTqG7nw
         JSsCHf6yImgbMc8wQWeyRJeuXrXVgFwInHMRIdEHtQ5WTZgYo5t7kj6xRF8FIRFy6V06
         gMcw==
X-Forwarded-Encrypted: i=1; AL+hErHlULX2Ujp265RsOMblIT3Sdz4tvdnt83Tqx4AB3i6HtHAIDByqquktoPuW4XCnrxKM1yg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeTvaTSgCSO7BuBosHDDbCaa6sUdaMP61JhqL5Q1Jkfqln/KoC
	enf3jaS7KdRETaAe/+NGWjCSfqYn8wjZba9ZNIFB5GgEKsxEFCgU+hzh
X-Gm-Gg: AZFdTZfZJuLdVxox3XAasCNDCV4t3mrW7ZYRdzOCI8s6bwlsK8hMf3v5gRkxqy2PlB/
	C0dAMb6YKed8renLgbYqzz2bx5Yf46I6uckYpz7OhF8AJ/Fw+srziDx7fp0grm1218naN8pN6oM
	YVaiweitfpTeRdpuYHYOccdXA9TMhFHFAWLyDk4VJgH6hQMoVMg0tyNkMLBNI7UYUyBUeJrV+Qp
	fVMkwZHvxWi3s1fZ6SqnNWqUzqVAqez/VFvc9cQ86k8HMDBer8vJv0xeW4PA6EGEoYU1c/DeUuL
	4p9nZ3BVD2hKz7/wqsVJEGEqAlUU+qeSCsV1Xc9BXSQAh6yx5rMJc4R9IiI0AHGUvyjEZ0citGH
	sAgnukLXxydGec+p1Vb4g66pnQNppY9sn4hwIR4PLAKu7E8HAZgxQpgFiaYmLLyBEMNCcyDzKiB
	4ZpEXS/rM24zfke5bJ4S6rcDFTrDadKL+wBy2CbM8pTuJEt7ykW9Kz38yjgZt9F9BX0NViwxtVY
	quyoMU1ZxjYaVQikJEFY7fYzITbo/oh1CPkU/eSxoq0pBioIJOMl2GpVUVegGe/9lEws40Rb4ur
	elswtemKkpvVZ7i/dywmZL4Y9PuC9Czn4Uq5cpA3uf6PDNwS3e4cS/ATqdom16K2boAlCDfaA4h
	G7FAwPwSK7DvQ6jZIe19fRTj/b3EMqnpcJJv0Rq7RfI/mGpUbMu0XU8twqVdaWabiNyIVkcqDGl
	qttey7n4GzVnMG9OZjbPpu2q9Oj+rpSt7bdOuJi0ch6GSQJf5qmU1ivKnkPhvEFFZzdqNOInW4J
	iaEQapACYPXDW9zp3c7zhQjWhoEVvyjcAWBMC//ilU=
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr49700325eec.3.1798827808666;
        Fri, 01 Jan 2027 10:23:28 -0800 (PST)
Received: from JB-DELL ([70.9.97.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm81895974eec.27.2027.01.01.10.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:23:28 -0800 (PST)
From: Ievgen Bondarenko <sactransport2000@gmail.com>
To: Kees Cook <kees@kernel.org>,
	Marco Elver <elver@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Will Deacon <will@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hardening@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] list_nulls: Check hlist_nulls with CONFIG_LIST_HARDENED
Date: Fri,  1 Jan 2027 10:22:44 -0800
Message-ID: <20270101182245.1976-3-sactransport2000@gmail.com>
X-Mailer: git-send-email 2.51.2.windows.1
In-Reply-To: <20270101182245.1976-1-sactransport2000@gmail.com>
References: <20270101182245.1976-1-sactransport2000@gmail.com>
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

From: Ievgen Bondarenko <hi@ibondarenko.com>

hlist_nulls is a variant of hlist, where the end of a list is a marker
instead of NULL. It is used for the hash tables of TCP and UDP sockets, for
connection tracking, and for the hash tables of BPF.

__hlist_nulls_del() has the same problem as __hlist_del(): if the node has
been freed and its memory is reused, it writes a value from there to an
address from there. For example, ping sockets could be removed from their
list twice before commit a134f083e79f ("ipv4: Missing sk_nulls_node_init()
in ping_unhash()"), which was an exploitable bug (CVE-2015-3636).

Add the same checks as for hlists.

Signed-off-by: Ievgen Bondarenko <hi@ibondarenko.com>
---
 include/linux/list_nulls.h    | 63 +++++++++++++++++++++++++++++++++++
 include/linux/rculist_nulls.h |  6 ++++
 lib/list_debug.c              | 56 +++++++++++++++++++++++++++++++
 3 files changed, 125 insertions(+)

diff --git a/include/linux/list_nulls.h b/include/linux/list_nulls.h
index 248db9b77..74aee17f1 100644
--- a/include/linux/list_nulls.h
+++ b/include/linux/list_nulls.h
@@ -89,11 +89,71 @@ static inline int hlist_nulls_empty(const struct hlist_nulls_head *h)
 	return is_a_nulls(READ_ONCE(h->first));
 }
 
+#ifdef CONFIG_LIST_HARDENED
+/* The same checks as __hlist_add_valid() and __hlist_del_valid(). */
+bool __list_valid_slowpath
+__hlist_nulls_add_valid_or_report(struct hlist_nulls_node *new,
+				  struct hlist_nulls_node **pprev,
+				  struct hlist_nulls_node *next);
+
+static __always_inline bool __hlist_nulls_add_valid(struct hlist_nulls_node *new,
+						    struct hlist_nulls_node **pprev,
+						    struct hlist_nulls_node *next)
+{
+	bool ret = true;
+
+	if (!IS_ENABLED(CONFIG_DEBUG_LIST)) {
+		if (likely(*pprev == next &&
+			   (is_a_nulls(next) || next->pprev == pprev) &&
+			   new != next && pprev != &new->next))
+			return true;
+		ret = false;
+	}
+
+	ret &= __hlist_nulls_add_valid_or_report(new, pprev, next);
+	return ret;
+}
+
+bool __list_valid_slowpath
+__hlist_nulls_del_valid_or_report(struct hlist_nulls_node *node);
+
+static __always_inline bool __hlist_nulls_del_valid(struct hlist_nulls_node *node)
+{
+	bool ret = true;
+
+	if (!IS_ENABLED(CONFIG_DEBUG_LIST)) {
+		struct hlist_nulls_node *next = node->next;
+
+		if (likely(*node->pprev == node &&
+			   (is_a_nulls(next) || next->pprev == &node->next)))
+			return true;
+		ret = false;
+	}
+
+	ret &= __hlist_nulls_del_valid_or_report(node);
+	return ret;
+}
+#else
+static inline bool __hlist_nulls_add_valid(struct hlist_nulls_node *new,
+					   struct hlist_nulls_node **pprev,
+					   struct hlist_nulls_node *next)
+{
+	return true;
+}
+static inline bool __hlist_nulls_del_valid(struct hlist_nulls_node *node)
+{
+	return true;
+}
+#endif
+
 static inline void hlist_nulls_add_head(struct hlist_nulls_node *n,
 					struct hlist_nulls_head *h)
 {
 	struct hlist_nulls_node *first = h->first;
 
+	if (!__hlist_nulls_add_valid(n, &h->first, first))
+		return;
+
 	n->next = first;
 	WRITE_ONCE(n->pprev, &h->first);
 	h->first = n;
@@ -106,6 +166,9 @@ static inline void __hlist_nulls_del(struct hlist_nulls_node *n)
 	struct hlist_nulls_node *next = n->next;
 	struct hlist_nulls_node **pprev = n->pprev;
 
+	if (!__hlist_nulls_del_valid(n))
+		return;
+
 	WRITE_ONCE(*pprev, next);
 	if (!is_a_nulls(next))
 		WRITE_ONCE(next->pprev, pprev);
diff --git a/include/linux/rculist_nulls.h b/include/linux/rculist_nulls.h
index ffbf5ed4f..07bb63b87 100644
--- a/include/linux/rculist_nulls.h
+++ b/include/linux/rculist_nulls.h
@@ -108,6 +108,9 @@ static inline void hlist_nulls_add_head_rcu(struct hlist_nulls_node *n,
 {
 	struct hlist_nulls_node *first = h->first;
 
+	if (!__hlist_nulls_add_valid(n, &h->first, first))
+		return;
+
 	WRITE_ONCE(n->next, first);
 	WRITE_ONCE(n->pprev, &h->first);
 	rcu_assign_pointer(hlist_nulls_first_rcu(h), n);
@@ -137,6 +140,9 @@ static inline void hlist_nulls_add_head_rcu(struct hlist_nulls_node *n,
 static inline void hlist_nulls_add_behind_last_rcu(struct hlist_nulls_node *n,
 						   struct hlist_nulls_node *last)
 {
+	if (!__hlist_nulls_add_valid(n, &last->next, last->next))
+		return;
+
 	WRITE_ONCE(n->next, last->next);
 	WRITE_ONCE(n->pprev, &last->next);
 	rcu_assign_pointer(hlist_nulls_next_rcu(last), n);
diff --git a/lib/list_debug.c b/lib/list_debug.c
index a137d23bc..bdd598a0b 100644
--- a/lib/list_debug.c
+++ b/lib/list_debug.c
@@ -11,6 +11,7 @@
 #include <linux/bug.h>
 #include <linux/kernel.h>
 #include <linux/rculist.h>
+#include <linux/rculist_nulls.h>
 
 /*
  * Check that the data structures for the list manipulations are reasonably
@@ -125,3 +126,58 @@ bool __hlist_del_valid_or_report(struct hlist_node *node)
 	return true;
 }
 EXPORT_SYMBOL(__hlist_del_valid_or_report);
+
+__list_valid_slowpath
+bool __hlist_nulls_add_valid_or_report(struct hlist_nulls_node *new,
+				       struct hlist_nulls_node **pprev,
+				       struct hlist_nulls_node *next)
+{
+	if (CHECK_DATA_CORRUPTION(pprev == NULL, NULL,
+			"hlist_nulls_add corruption. pprev is NULL.\n") ||
+	    CHECK_DATA_CORRUPTION(pprev == LIST_POISON2, NULL,
+			"hlist_nulls_add corruption. pprev is LIST_POISON2 (%px). (next=%px).\n",
+			LIST_POISON2, next) ||
+	    CHECK_DATA_CORRUPTION(*pprev != next, pprev,
+			"hlist_nulls_add corruption. *pprev should be next (%px), but was %px. (pprev=%px).\n",
+			next, *pprev, pprev) ||
+	    CHECK_DATA_CORRUPTION(!is_a_nulls(next) && next->pprev != pprev, next,
+			"hlist_nulls_add corruption. next->pprev should be pprev (%px), but was %px. (next=%px).\n",
+			pprev, next->pprev, next) ||
+	    CHECK_DATA_CORRUPTION(new == next || pprev == &new->next, NULL,
+			"hlist_nulls_add double add: new=%px, pprev=%px, next=%px.\n",
+			new, pprev, next))
+		return false;
+
+	return true;
+}
+EXPORT_SYMBOL(__hlist_nulls_add_valid_or_report);
+
+__list_valid_slowpath
+bool __hlist_nulls_del_valid_or_report(struct hlist_nulls_node *node)
+{
+	struct hlist_nulls_node *next = node->next;
+	struct hlist_nulls_node **pprev = node->pprev;
+
+	/* See hlist_nulls_add_fake(). */
+	if (pprev == &node->next && is_a_nulls(next))
+		return true;
+
+	if (CHECK_DATA_CORRUPTION(pprev == NULL, NULL,
+			"hlist_nulls_del corruption, %px->pprev is NULL\n", node) ||
+	    CHECK_DATA_CORRUPTION(next == LIST_POISON1, next,
+			"hlist_nulls_del corruption, %px->next is LIST_POISON1 (%px)\n",
+			node, LIST_POISON1) ||
+	    CHECK_DATA_CORRUPTION(pprev == LIST_POISON2, pprev,
+			"hlist_nulls_del corruption, %px->pprev is LIST_POISON2 (%px)\n",
+			node, LIST_POISON2) ||
+	    CHECK_DATA_CORRUPTION(*pprev != node, pprev,
+			"hlist_nulls_del corruption. *pprev should be %px, but was %px. (pprev=%px)\n",
+			node, *pprev, pprev) ||
+	    CHECK_DATA_CORRUPTION(!is_a_nulls(next) && next->pprev != &node->next, next,
+			"hlist_nulls_del corruption. next->pprev should be %px, but was %px. (next=%px)\n",
+			&node->next, next->pprev, next))
+		return false;
+
+	return true;
+}
+EXPORT_SYMBOL(__hlist_nulls_del_valid_or_report);
-- 
2.43.0

