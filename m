Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997415;
	b=zJIWAETEc85nuGyu9rVLj1n63zIcLtVyylR8nhHr7QhRq46rx5UNpldVirLyQ8o6oqWi
	 fCbF0+/49tJbhS2m22f/JYYcczBCXGYhXMl8xnQYPfcZsA3vdmR7f63rY4Af1xJhYmhhl
	 E41KhYon0hhtOOVBg6Vz6mzJpI7QvuEkNpSyUTXuHn8HCLQUu8XEY4CPnubCLNSGrxA5z
	 nPDnWyBOlQA2TKljUjLoc7dbWGdAI6wIaNV0XY8DJrUYSL8P3qokI7o1++s1VoIRHGgij
	 9ZqEpd26OViMZlS5U7MyEfM06/yitqySRbzIPADRSxmxiHpgAzc7pZT/DTLgcJaaoNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s7zfh/ayLmfZFm/gA0NI+oyunwJsWyLF6Zar/oVsmfg=;
	b=R1DeJcvwL2OxUIPDbfBvOcolhBzllsY4qpQIUc58whJc4cR+cDSzCwfVSXcXL2IkPWtg
	 Wef78xat1cMfboacLAp7N/1NOCFlb+TUtN3Ob/6aVdR3HXM/zDa21cABDG3ZY3cLGc6Gk
	 TNsb2+36pYz6UxAQF0Jp5V7GcRZGSitNjIKWBmDigVMa9TCwoXmSCaiPK4Ko7A1VqR6GO
	 uYOHKFzTnBYoFH+nvee31AK/C28KT5mW+48p8g3aufPu9Gb+uzg93dQI9w6LCSbJzRG0V
	 ao2yEyez7HmNrJhRqawQlZzT83CI9bq/mNUQ14dmk8Om5eW+RwSWmttAsATsKfQttTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iiHn81vI;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87AC606A325
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C87AC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iiHn81vI
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385c497bf94so1300588eec.1
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997414; x=1797602214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s7zfh/ayLmfZFm/gA0NI+oyunwJsWyLF6Zar/oVsmfg=;
        b=iiHn81vIXJylWAChEItNc70I64ARhi5/GJwwU7PP4jy1wtru5n/xQR7IHxEaFzzOXy
         xFzBHKCMiZnzesYB5FO7pFWObqKRoH4r9EQuXwIEImScQqJVjFcj0Qm3/U3qy0Oynqq+
         fqYf8NJW3ZDdpzNidoOffM53nU/PgQp2e3bxrLc21BUgELjg+o8JEiwf9Xce4ewNOPBY
         TC6RN9BbrQbuINoa8VjXZ0IwDGNpCrltUCDIW+MvZZ+groHxo5Dz7qhl8kZhyDhZWz13
         2oMmlPbE9SVvAg5D/JlplicVncJUqk45KzQkoEBstf+hl0Zm33pIQ2T+gzmJyFTKizG9
         uu1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997414; x=1797602214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s7zfh/ayLmfZFm/gA0NI+oyunwJsWyLF6Zar/oVsmfg=;
        b=nnvjZ7HsTZZW8LkxaQx9u38yw+1bLiFmuaXodkfgbd5qQ3oUPu3ApRTjEqKcDfEzp8
         rOkCESTYX/gAD2rmA+u06ecAf3YAMa0vcl7e8bP5syG7a/e6m+s7Nan0XvUIj07S+uFc
         vTZAP5XlD41ZLOvI9av3G1pNFM9Jldw/aOnc1FbX+lpEl95zS3Xes9xYONN6xJ7g59Uz
         0AVahENr55vidvhguGd4tPtX6UVWf15yNnUqTRoJUnD3Tvwy3LAJok1I0Lu/4b34QBVb
         NPZrulLdlbnVQHLlO3tDipFWkQjDe81ONnYO5sp3fpJdXd0t0JrpRjtONlnfOG5WdBND
         TDew==
X-Forwarded-Encrypted: i=1; AL+hErGr4WK7kI+PhkIABOuspGog2DVIXEXnPdNA5zmlb4MV9rBnxBmuWrqmDQ+3NwMw5BSEkUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo623htYkeJanLwIsGdEO3Y8spWzZJRYkfpx1sabjoIMfnv6FH
	ZTagQnOnWHjYSK6qs4Pb7HO0N6cA0YNgC47xuNwfHvz8heFgVu/myQEm
X-Gm-Gg: AZFdTZcevIR6H8PRA8SMdP/0pWk4lOA5IaTlrN7d6POrnpBuzSkKy0OhwOPd7uFeXYn
	C5La46pZR44uW6+ArKEW++C8d40caQaApQJXs2XDiLDJRtz8VK8Pq/e2LTrUkiiiANODAAZHAon
	oXlnYRtV9/2tTXoprF6MbK+BiiL0Ty2L0MLmL5yMgLsZurwT0nZkXNArbuvsT8zxB+2pZOOY2NA
	UjxKtsH5LnfKGaC8YIvWsyxxmvbWySfeDkVTy/zHhUQqHszjCF21k0mII4z8jkDnXTJeAK8ansK
	oj8lZpCf5GOTPs2xr8BJi/Qojpypy7i461NQ8pc8Ssbcl0R/DwAgO47P7ET2x/mdF+jhKHztXnW
	0opQ45fwCKdZmK5UR/5OI83WTVcS63SJ0BugAKOX9A8rNdGbzK4G5c17JCI4CmzqXswtDrKIQ9P
	Qh1cE0Y34uw+4GRHhQDm58FLl7sYYZx5RXgX7T1dGWuPdjUMOP5rQEaC1RqJ0baQ0JmbHOilquv
	064+kRYx7W2O3i1O7SxiOu1ItCiz4DUjlJj1LPqHLfBTXOvbMa+8y9+AD3Ej/DuozotE2nzpSFV
	eIChJ9kAqXL1ELXPzMua6f+MLPRUuKplC5IZloMGwtmqWZPFI/JujUk7Ny3gPxvXx9DUIBnjYPW
	snZyQHMsnNh/cjq2gxRKlc3V2rRP+/vU6LYgOUrDqtUG9wAA5LWsobSaLTxJyu9gj
X-Received: by 2002:a05:7300:3c20:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-389e34b0ae6mr2783707eec.5.1796997413789;
        Fri, 11 Dec 2026 05:56:53 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:56:53 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 01/17] srcu: Move callback mutex acquisition to the GP end wrapper
Date: Fri, 11 Dec 2026 21:56:14 +0800
Message-ID: <20261211135630.1294602-2-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135630.1294602-1-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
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

Move the srcu_cb_mutex acquisition into srcu_gp_end() so callers
that already hold both mutexes can reuse the completion body.
Keep the size-state load and mutex releases in the completion body.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
---
 kernel/rcu/srcutree.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 75ff54c9025e5..1ab5a1cdc1635 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -983,7 +983,7 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
  */
-static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -999,9 +999,10 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
-	/* Prevent more than one additional grace period. */
-	if (!is_atomic)
-		mutex_lock(&sup->srcu_cb_mutex);
+	if (!is_atomic) {
+		lockdep_assert_held(&sup->srcu_gp_mutex);
+		lockdep_assert_held(&sup->srcu_cb_mutex);
+	}
 
 	/* End the current grace period. */
 	raw_spin_lock_irqsave_rcu_node(sup, flags);
@@ -1089,6 +1090,14 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	}
 }
 
+static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+{
+	/* Prevent more than one additional grace period. */
+	if (!is_atomic)
+		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
+	__srcu_gp_end(ssp, is_atomic);
+}
+
 /*
  * Funnel-locking scheme to scalably mediate many concurrent expedited
  * grace-period requests.  This function is invoked for the first known
-- 
2.43.0

