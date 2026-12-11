Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997491;
	b=wf6vjlbOxwOSz0b7mqKelDZE43Z9TDCXunVEUsQyuDKFP/DgYIAW3Gm1MvlTx4KMCuh3
	 DFaR5TQKw+4NbEPMPP1+4+hh+kMY85M2/Sh7LZq350FxdrUU6B8HzRma7CJVh0RQ7qd1f
	 PaL7SzLpjqhEUrlgTIgDyreTHSJqbnJdeG6NRIov4ScqMHq6LIObcQkbfzgLr4osuSPQN
	 1/VNlGR4o1VwxR4TpFAQ5LcAZqYYnpJmF8/NtlZgPUYtHpgluU+PBTBSqk635H/gcNlYe
	 gCQ4h5OAH/OMg2UJ65skapsB/Lg3ZnmoB0oiJ58VQjhjNGnNifNWy/47YipqsLBq1/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SN0m8QXsF3rs8m0HSLpqDLRqM1iDw+9rASjWZLAMAEc=;
	b=iToChPF4OWvilgpeWGAUbWN7rII2vM8qSPj+6zCn5y8Clry3jRJ/qY/yOdpmbtByTmt0
	 VqTimXkwzcMiaABWjp0bT9Az57SkFWrF11U4sDW9iT56qEzDPdU6zXOv+A+vVBQV0gXH0
	 R2PfMEIqqQrcxKuXnXiNlsT8Z6UQfgHW+fJYNR6yTaD2VRDBWfgCWhr4feRb5ICybpZo4
	 aOHRnptzoFpuLPUt/gNUMmoUixtUp+jokPBovDWyIdkuqiqtprf3ZqSTWOPmxBS+xvvvY
	 3bdndg3TsOfSXp2xa0l7AGKW+fr9rtartprRbjIkbza/JSMTANx+3tTeR2yDVGDSe5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYSZbq9z;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420EE606A31D
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 420EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYSZbq9z
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf36e63so1363914eec.0
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997490; x=1797602290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SN0m8QXsF3rs8m0HSLpqDLRqM1iDw+9rASjWZLAMAEc=;
        b=UYSZbq9za32gaoFQpv51uTE8UB5UCmBwU6PvGpi/RI3G+UoY9C7g9rWYvSd/ZKH9s7
         TriwGocE/0Knn9My0wYC+G6hZ/rwWXY3x1WF82MrDGk6SSjLwUbOFf0TAF8s/J7rlY2+
         UL3WrUR0BtxqStiByimYzHdNoS8l0Xq9BDXuOviTeNo9a+LVi6u38q/lCrryVLXTgmdN
         QpJxtHHSWW52g9psjwAW/F5cG1NnJ6GUH4Xl/UaTKRsSpp++xBI3vHjvqWfQvpuNPkBg
         mar97pIG2jP5/46Ny2v8hXyjrDuZaJ3A0I6k4bpmSYf37kDqYWDRoc0on8rC1oNWLOT5
         Kz3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997490; x=1797602290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SN0m8QXsF3rs8m0HSLpqDLRqM1iDw+9rASjWZLAMAEc=;
        b=LK+hTsgdBSXuuFVOsqCb6v4Mf1Thhn0R4cXwIvkh5xx0/VBT25ZqmS6VRUX+dyr0Ka
         qJxdORMkROXyjYsO9Cdc3LnKHKxzG8xYZyLeyo1b95cNrYzsMLGUht25MKGb/hNOZ3VE
         gXKAVjMigIH/ZRHldHFnMuhM+gSiUULNZEnYs5I3UgCk1ClD5Jm7EvhHRv7ifOis6Ldm
         5VSkeZKdH2nmsEw0QjjLTPZzpDti6Fu19O+lG9IGwCEGR2OduqGFnu/DhMY4F/40L14K
         KoUuAlnwAeBe0hV6hIIqIXSdovHvr42MYKZz7frrstfSjzWSkcruzTJdQDx3KfbbEnnT
         aa6g==
X-Forwarded-Encrypted: i=1; AL+hErGzlktGQamiH7krQ4fiDyvG3ASoP6IAVbsFMWvQR2cQ33u9LRPIxyQYkXeYl4dCxSD5EwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uECWW28y3iQqeZuIi0cD/Ailpx4YaGBmgo8PaCBdhSDVihSfwRf
	sbnkak74nnF6lAX874gKclj9PvCBkXHv+u/m1Y+So2YBjjmFlR3KzR5C
X-Gm-Gg: AZFdTZfZ/F0riTO/WN8U/gj29GKdlOZrGjp02+ngGoKf8f/jQsL82HpuKLJxwXj/0eq
	xCYWnTkXvtjbPw4wWvNqeWGKhOP3aKxlWICETz8igi9wlJCuO+cETDkzgY/+RWjwF+VLPmF7l1S
	UBGG8vpJHa73y5W9yInd72uzJ9l1CojKmq5IsKz62MS45P/2VSJQWRX1bdAaoXyhdaEyKzY0fE4
	g+hHOClSa/EAml1MFc+dhDl93ooiTUEBqk1jSZ7XgPLee0l646zG6Yv5eQObgM57wjo3YW2GfF3
	HitSmbDrsfLU6pKeA33Y0PqNw9S51+L4tbBQ7JTZDfJxNrflafhk0wFzWzYZBQNe0Bwa63GAnPN
	mRYqc++yvTsnOjExMLI6pG3QK2+SCNZDon5qV4W9bzwxuAxSE6qp+7smWRH+kdf25c58+8C0oX5
	uKcBZWEIytWpVN8sdtpvP3cUDWhE/WIQPDwVNW1EuMT4T4Z3GKqxSNyobnjlqd1Y3WLtR/aZPN/
	qC6fLQFGyXE7q6KDJwmEMyYnA4LwdWaqjHm2WfDJ7QUJ5471R3Fv6NnW51Otnw6kk6GHiqjT8pr
	r9X9j53pFkP9I4WRZ8exZJrGlHZLsJBQF2f8B8g2NhnxzTm8HWJu2+nt2330vXQ55FmbULdbBSj
	GbL7h0VXbxGMKsSx3c0caUruxgT1bjtB3xPN0zI8VwKc=
X-Received: by 2002:a05:7301:4902:b0:386:a193:7eeb with SMTP id 5a478bee46e88-389e3684239mr2405115eec.30.1796997490192;
        Fri, 11 Dec 2026 05:58:10 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.58.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:09 -0800 (PST)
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
Subject: [PATCH v2 15/17] rcutorture: Test NMI console-log boundaries
Date: Fri, 11 Dec 2026 21:56:28 +0800
Message-ID: <20261211135630.1294602-16-kunwu.chan@gmail.com>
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

Console logs can drop records, duplicate results or split lines.
Verify that the checker requires one complete NMI coverage summary
before the matching successful test result.  Reject logs that report
dropped printk records or duplicate test results.  Accept a split
periodic histogram when the final summary and result are intact.
Check malformed summary markers, including one followed by a valid
record. Also check successful runs with syslog-prefixed records.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2: 
  - Test syslog-prefixed records and malformed summary markers.

 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index c07d24824e703..79a77f861a771 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -117,6 +117,74 @@ srcud-torture: NMI coverage: reads=$exact_count samples=$next_count too-old=0 ca
 srcud-torture:--- End of test: SUCCESS
 EOF
 
+check duplicate-test-result 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+srcud-torture:--- End of test: SUCCESS
+EOF
+check incomplete-run 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+EOF
+check failed-run 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: FAILURE
+EOF
+check missing-final-summary 1 both <<'EOF'
+srcud-torture: rtc: 1234 ver: 1 nmi-calls: 2 nmi-cbs: 2 nmi-reads: 3
+srcud-torture: NMI Reader Pipe: 2 1 0 0 0 0 0 0 0 0 0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check duplicate-final-summary 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-summary-separator-then-valid 1 both <<'EOF'
+<1>[   5.000000][    T1] srcud-torture: NMI coverage:reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-summary-colon 1 both <<'EOF'
+srcud-torture: NMI coverage reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check bad-summary-marker 1 both <<'EOF'
+srcud-torture: NMI coverage:garbage reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check valid-summary-after-malformed-summary 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=broken samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check summary-after-success 1 both <<'EOF'
+srcud-torture:--- End of test: SUCCESS
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+EOF
+check different-flavor-success 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+rcu-torture:--- End of test: SUCCESS
+EOF
+check printk-records-dropped 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+** 3 printk messages dropped **
+srcud-torture:--- End of test: SUCCESS
+EOF
+check syslog-prefix 0 both <<'EOF'
+<1>[  6.000001][  T1] srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+<1>[  6.000002][  T1] srcud-torture:--- End of test: SUCCESS: nreaders=4
+EOF
+check split-periodic-pipe 0 both < <(printf '%s %s\r\n' \
+	'[    5.000000][    T1]' \
+	'srcud-torture: rtc: 1234 ver: 1 nmi-calls: 2 nmi-cbs: 1 nmi-reads: 3' \
+	'[    5.000001][    T1]' 'srcud-torture: NMI Reader Pipe: 2 1 0 0 0' \
+	'[    5.000002][    C1]' 'other kernel message' \
+	'[    5.000003][    T1]' '0 0 0 0 0 0' \
+	'[    6.000000][    T1]' 'rcu_torture_cleanup: Invoking srcu_barrier().' \
+	'[    6.000001][    T1]' \
+	'srcud-torture: NMI coverage: reads=6 samples=6 too-old=0 calls=2 callbacks=2' \
+	'[    6.000002][    T1]' 'srcud-torture:--- End of test: SUCCESS: nreaders=4')
+
 if test "$nfailed" -ne 0
 then
 	exit 1
-- 
2.43.0

