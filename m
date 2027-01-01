Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818172;
	b=f6wIrBGzScOZQHr/TltnpDlZ6pyZ9BmTVIpvlaP9as8tnW9MkDiM//p+bjk5KDmkXo20
	 EdmyFz3lFmyCJ3DOxNog8tAFutxsQCEkd1v21Iz8YYzjgjt+8B7mGCyIztGTxUJaPgcQU
	 S55y7jajNG4KQ5wq6t7fS6gLr4QEL4JZJgRdy0wAsa7ovmZ6f2gHwueCjptsX7CfDEGD1
	 rs+T4Rx7bquPoGm/Glt1f3fuQZafNbXt0NkcRcg8gRNHUd3TTAnvk6vWBOHO5aSN9wxPE
	 bBy/I+y3XZvCcwm+68trV5XUqDZMvs/0fmQG0eq17zvYfwW+3fxQsgK16zZXULh0L3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818172;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=a6lCLiC0OisGrOlTsJDrW+X8vL2mMQpU5/BNZVGUqNk=;
	b=NTZvwBUZjYuvpASaVrMdQMwp4gTJzzBesIIpFp7MuA/4b3aTyeeWrKUKRvH7re/zWy4/
	 OVusbcg3a64Thm0JUBtQCMnCvHkhLkEQyQdiW+fDdaNwP80meatth3Gl0+s2oyxo30jYR
	 ZGH6C8qXwyUK1dVvD5mxYLGTLkEQxcZ93sBCMLDBFxODrmc6lcPM+ickQ460twuMZXQ6e
	 Sj2FHPLillLl/D069JSf1g0OqIGx2ybC8ZJOBaqnKRwb8uAaIKmxsoqSHR5eNRMkaiRCo
	 5Mg6KAxqQaSzWHLWQmIQYSAIwyKd2cQV7oIbq74+ozL7HiUOUfV9WTLQoIKMSBLAkMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CB0606A698;
	Fri,  1 Jan 2027 15:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94CB0606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAB32EFjyTdrgZOWAQ--.28048S11;
	Fri, 01 Jan 2027 23:42:46 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: paulmck@kernel.org,frederic@kernel.org,neeraj.upadhyay@kernel.org,boqun@kernel.org
Cc: jfern@kernel.org,josh@joshtriplett.org,rcu@vger.kernel.org,linux-kernel@vger.kernel.org
Subject: [PATCH] rcu: order jiffies_stall update before rcu_seq_start() in
 rcu_gp_init()
Date: Fri, 01 Jan 2027 23:42:27 +0800
Message-ID: <179881814721.715276.10662236812078138416@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAB32EFjyTdrgZOWAQ--.28048S11
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww1UKF1DXryfJrWfCr47XFb_yoW8ZF1fpF
	ZFkw1jgr18JFn2ya9Fv3W8XFyDWw4rWF47G3WDCrW0kayrAwsYyF9IqFWjgrW5uFnrXw4a
	ya1vk3ZFkanrtFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20x
	vEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj
	6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxV
	Aaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ryrMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCj
	c4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4
	CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4U
	MIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r
	1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBI
	daVFxhVjvjDU0xZFpf9x07brQ6XUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In rcu_gp_init(), record_gp_stall_check_time() runs smp_mb() between
writing rcu_state.gp_start and rcu_state.jiffies_stall, calls
rcu_sr_normal_gp_init(), and then invokes
rcu_seq_start(&rcu_state.gp_seq), whose smp_mb() sits after the store.
On the empty srs_next path, no write barrier separates the jiffies_stall
store from the gp_seq store.

On weakly ordered architectures, check_cpu_stall() can read the new
active gp_seq, the previous grace period's stale jiffies_stall, the new
gp_start, and the same new gp_seq again despite its three smp_rmb()
barriers. If the prior grace period finished near stall timeout and its
cmpxchg(&rcu_state.jiffies_stall, js, jn) precedes the new store in
coherence order, check_cpu_stall() can report a spurious RCU CPU stall.

Add smp_wmb() immediately before rcu_seq_start(&rcu_state.gp_seq) in
rcu_gp_init().

Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Verified against torvalds/linux 4282ca8931bb and checked under an
AArch64 ordering model (before: reader sees new gp_seq bracketing stale
jiffies_stall; after: prevented). Trigger requires the empty srs_next
path and weak ordering; not reproduced on live hardware.
diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
index a8ede50..33c3003 100644
--- a/kernel/rcu/tree.c
+++ b/kernel/rcu/tree.c
@@ -1878,6 +1878,12 @@ static noinline_for_stack bool rcu_gp_init(void)
 	 * the rcu_state's gp_seq, for a reason. See the Quick-Quiz on
 	 * Single-node systems for more details (in Data-Structures.rst).
 	 */
+	/*
+	 * Order record_gp_stall_check_time()'s jiffies_stall write before
+	 * starting gp_seq when rcu_sr_normal_gp_init() takes the empty path.
+	 * Pairs with smp_rmb() in check_cpu_stall().
+	 */
+	smp_wmb();
 	rcu_seq_start(&rcu_state.gp_seq);
 	/* Ensure that rcu_seq_done_exact() guardband doesn't give false positives. */
 	WARN_ON_ONCE(IS_ENABLED(CONFIG_PROVE_RCU) &&

