Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141933;
	b=W9SHi/PWYQ+7M3eZiNdLF9EwFbgXCzjCRI6srJrTMiE+lf+5rMolMPoh7UAvtW2MFF7K
	 q57wHRrDdXvOtJYlc+u1LSBw0irXS8Pu0WBwh5/09rzNLckAklOcHn640589TzuFCRXzp
	 baJb7CnPV6m5Ko26kjpRMvjONZkt8uTLGsW3/BMMAlkTlCsqN3EOtQv42FpqntAQ7oHHF
	 r0Hy+WN8jBHG2BHMghP3vMbLdQYfqaA9Rn3p2Do4fk1d6UgSC9Wf7o767dDngis5d7o1K
	 nEb7NJvhnLwKWo0ZT1Ey4BPJBVZFCbRjCEbnK862M9mFc2cc8vAoJrMgPTAXqS00Zhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JmurbYAKVqA5OFgczIUiHlrwb9oh5LFZmp25T45ZeBU=;
	b=oLJARGcxZFJAC/mYRokkxVNyCGQ06zoeqW6cxJO9UvfwppLSw7Cz6xXgudWrcsSkopSs
	 ebr7a6yuKtD3Vxp+K+YDS1mno4rOkw0YhDuIHAL1WRArVJP1JEWDn4b9FKsiuGv1theEL
	 0EskMLUfO6ESlyUOU5a7U9eh8ng46iJVpyJDqY4vGeRY92zRIPzyop868MmmaUM2XHbiL
	 /5NM+WcWtgMdgGNu7sjTo6OIR7s0DnEhi07PFhZR5lUPybXgv2vyiRXknoirAi8KbhJ7H
	 z4kH25ru7jsKsKgAJb4ABgH5WIitpYBUaKYsei/HDAbb6Dov5+eQbzT/6B+5qzB7LkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQ7gi2K1;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9E7606A32C
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D9E7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQ7gi2K1
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3869f03af6aso11273944eec.1
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141932; x=1796746732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmurbYAKVqA5OFgczIUiHlrwb9oh5LFZmp25T45ZeBU=;
        b=QQ7gi2K1dNNC2VbSMgcHKcHkIDsmNsSNpMkjTbr+ObO8a4Z846UuTCJMoIzN/wBUrL
         cxv71K6gD+pMommx0Y8j6MgxxD0cqaHNAyrNcaZ9judOetZ9Ev/QLMyMbgBYxQBP1Fsy
         2VGtsnsmR3a9N0b2aX0ayVvK4fPpy3SFUM/USJ+Knh7bd0V7ZmG0Z0EgXDZhlMJ7i+NO
         oECR01kZp1sKthMOJYop+CoQsvFK/vI/I2zBNaEmSXNBHGsb/6+j3ssx9R4OHuai6RGD
         eJRWL6rClygK1w2vsRP9Xw1LUXotjhtORcz5YVMdPedB3C2N+bgrTRcW8ZaAZfm3V7gT
         lYxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141932; x=1796746732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JmurbYAKVqA5OFgczIUiHlrwb9oh5LFZmp25T45ZeBU=;
        b=u1cVagY3FEZ13mKp/mUWeZg005FA/r700p81A0eKg95NnVXhvIw2Z1/qjz2RwnPa0V
         Pr0xaqwQXLlYxm1n2GXhTQIzjUOL0zji8bZq1nzh0QHXZao8jMuGLjWj6ibAq6s1g+pn
         8flj2u5SulOEHu1FeIkKboQcjVEFHccY2VU1kBmNUm9QEiStaI7J4fIGzz4uDG3eq9AS
         yg92b4AXXGLhJZ3Nqzm76wkRtrZWji2LYtg/ytLqpBGsSMHlGfiIWmnRPJ/5nnyxBOSu
         wqQL0wqYzdPETx0bWXWccURiiPU7QQrI56ZyizszuH/otZ37ZenIoi1HG3T76HpDq2bR
         8iKQ==
X-Forwarded-Encrypted: i=1; AL+hErGM0Be9MlLt6uJK0wgM2mbypkaJAbeEQZ1W3Bndahw5EhPNp1TmdE+2S1jPObATZUDSSgY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pJuSWM0fYn9m8CQvsFa6he9POJ2qEzJY/PYEtgRKK7wtEXMiD
	Pe2qcu8TU5NZnKrmpk94OUIZgerK3cEimOl5zJe7EiQtUjw+8JbEct5r
X-Gm-Gg: AZFdTZeBNm28ebCo+7d5uvkeHJZuBV7O/vT3WtI1N2yl3Cva1xzIOn7H7GPmB1VzwOL
	NkkWIMqKALQza71gYrIl1MnIs8bi1fZVO6Cm8Cec7liXSQsnifEbuyNleufsL5i5QQuPAugf/me
	C3WyD1CJSRNDZyoTGSK6coAbmcg1TunObPzwCD7RUhgf1CrAOukN5rFLeq8xKJCqzV6cB2D+BHz
	0HY9jLtXZLtI0SKtLBPM0lfpePGN9i6yskB/qICtIeuqUtzIFxu4aQ8D/Hnq/VFLYaNhtOXiY4B
	nQjgaqXTCfEdaeNxzgx5HeqDoSQUTDgJ0+wqNQwhYs3rtqvavdaLYA2GkLWCs+f7n5HT4JNkd45
	q9Kh+uL943a9oL2hxNdeRwBaTsA1WeKaBJvykXF81jQZ3v+R8Z868lfwEKLMyQPyD3yo+0W491M
	+x3I7THtQ55Isu5mQ8BaUZOaS5/6AiaO1jpxd7PO6Nvinr4PiYWx3jc5SnM8DxEdzjAn+aOGsuG
	qo+XvbbnkqJmKJfeh7y35FDBpAnEKhJTPqQGqHqPKT/GvA76/uHoeWRXv9PPw5/CnE0HmLq9e10
	b16lilkJGIZmaB16lrzkjedT1Ve+fwxFt1Qw+A0yW89eKgYz+ZYBr0/1yxMc7EM72K6Of/zKfA6
	QLldNb6A=
X-Received: by 2002:a05:693c:8084:b0:386:c5d3:72fe with SMTP id 5a478bee46e88-386c5d37550mr22476924eec.0.1796141931553;
        Tue, 01 Dec 2026 08:18:51 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:18:51 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 02/17] srcu: Let GP completion take a size-state snapshot
Date: Wed,  2 Dec 2026 00:18:00 +0800
Message-ID: <20261201161815.1637481-3-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

Allow callers holding both mutexes to pass a SMALL or BIG size state.
The existing wrapper requests a size-state load during completion.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 1ab5a1cdc163..16b1a6b677e1 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -974,6 +974,9 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
 			srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, cpu), delay);
 }
 
+/* GP-end sentinel, outside the size-state range. */
+#define SRCU_GP_END_CURRENT_SIZE (-1)
+
 /*
  * Note the end of an SRCU grace period.  Initiates callback invocation
  * and starts a new grace period if needed.
@@ -982,8 +985,11 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * instead prevents more than one grace period from starting while we
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
+ *
+ * SRCU_GP_END_CURRENT_SIZE reads the current size here. The fastpath
+ * samples SMALL or BIG under both mutexes to avoid allocation.
  */
-static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -996,7 +1002,6 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	struct srcu_data *sdp;
 	unsigned long sgsne;
 	struct srcu_node *snp;
-	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!is_atomic) {
@@ -1022,7 +1027,8 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* A new grace period can start at this point.  But only one. */
 
 	/* Initiate callback invocation as needed. */
-	ss_state = smp_load_acquire(&sup->srcu_size_state);
+	if (ss_state < 0)
+		ss_state = smp_load_acquire(&sup->srcu_size_state); /* Size-state publication. */
 	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
 		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
 					cbdelay);
@@ -1095,7 +1101,7 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* Prevent more than one additional grace period. */
 	if (!is_atomic)
 		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
-	__srcu_gp_end(ssp, is_atomic);
+	__srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
 }
 
 /*
-- 
2.43.0

