Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997486;
	b=4Tu9C3M4pu0JIOs/QZy/R2RmlgeXp9ZKPo1Pfg0Nt9WgfJvsRLFhhgEkhJq0K1/c6n7H
	 7X6Xoj9efADbtj3I7u799qrJmDSVbrbglgFZE0OWrQlTYTYj8IgOUy5mM5pof8bWSb9D5
	 2fWI94SaXuOlbO78fqHtSTZjTLt1eZBlmjEvqXdKcBPH0CjkbzUeA4YOlmvJAGtDjZgiv
	 qk6t7+dp98X/15VKBKZ5/HrPZG06swdh1j6tVPz7xqNh5zTS1kxzVIeJ+8J/yY/T8BMiB
	 j0WlXNxG5D3DOegEwWQvnS9IZLGpHObb9I70QqX7wV4HOZ6z7BrbSLrZGmCUpZobxRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2/KpsIH6g+XonjXhaOt2F1CVNl6BUvCjmErq5/p7s8k=;
	b=1O88sTHSqhT40nlb4BV3AeGK971ZPwQl0+ZYmZwOd7BuNbT7GqcFakXtZoT18dDY2d/A
	 FFYqnhnWxl8VGNSK7/7WkbXlXynfy2FxD7kUJ4jtWmROhGc+czS1eHVYdUP5oNMqogtof
	 GvxGyGs3BFvPEGghNxxpMMfBq+Ph3TjoQO5wPlKYqV4ynbx95VXBX0ObRtW3lUuDvOiem
	 elHoQYadEkqCSrn90MCSFOAb1DTIFtcIMQCsZEbSpNy/x3gJ/XcZ+0v2Hyzow3FClx1yW
	 oxQx6V31T9DJyy3EzMXG689SYmOdK8HSRqXSwrpVm0PqLZ5M3ZJizBBalhoMDGp0fWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np9cGTXg;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7C7606A325
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB7C7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np9cGTXg
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso1198923eec.1
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997485; x=1797602285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/KpsIH6g+XonjXhaOt2F1CVNl6BUvCjmErq5/p7s8k=;
        b=np9cGTXgf5GpKkbYnrEcLRSFzPszxqyiK7q05jXyZLpCytOwtZzd8PjgyuRMuCbrI7
         bjnO1a458hYF3INEovaEjlDUQohxabEhwYEkURTNf2NPIkADjfluPPo5lCEO4mbyjNWc
         oB8Kz7wTG4R819yMgDesWDeC9DJAtTbw/PMgTK63zPqEo1IJKnqGeo7agVTu9N3V7T2C
         k/ON3k2zcAKRYrVNYwmdhgdTnOeTm9tbKkbJ8/vtouRXLHXEYikPb/cPHm5SfEY8J+Gq
         pot7Ot1R3N0GIIcos6aHb5mxwQ7b/vjfR0vF69z1oVxpWdiztKRxNJCU5Aasg9h/XofC
         eUbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997485; x=1797602285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2/KpsIH6g+XonjXhaOt2F1CVNl6BUvCjmErq5/p7s8k=;
        b=T7B+CRRl53fTcr8t979vZnrfjJelYwOi3V+gxC988CrF/Zh2yAfhGXRH1u2mtt7amk
         FnfEJxL5OuBoNwj9034Bb2Js7CFDUQSutmM3+qR2hO+wzWA6AYb1B+t3CmpEnwn46oMx
         zuKRHE8RQ7w3zvS2raoX6T/AVgshHkc6AcLJPqgfEiwheA7FnjDOIJma4lVKhVR1imli
         z7cPlDSah9hyPvaWQF1BZl86gqJMWgsofdaocL0greq9IaSMIINZl0SqGk3f2hoH7235
         yqdHa5XVfiBHV3uganYkeyOO0h1xkyNRhZ+mhm++jVqJHwnkoQ35HGldq0USE/Q6stMd
         Dw8Q==
X-Forwarded-Encrypted: i=1; AL+hErGw3CBfsM8cLdu50aNMrDSUxFryWavuy8oye0/s8KLNKfPANipGZu7SYgfKp4/mkk+OzWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2GBagAJ4RZbL5OaJYgNXAj69N1+Cd/Be9FIZktVogAji0WIac
	NuVge5BoxyiZFlEQZ8Iw45/F4VAxsnVYND+Hu1JHEMQpNFjX5oijV2TZ
X-Gm-Gg: AZFdTZc00Et6DERXYfsI0yyBWOWnSh6xm/K76sGVmzXzb8P7q6csSW0GIgz/u/TvAQw
	IH1f6Qs6Frl8yuOMSkOYmeBL0nqHSuEdhGpjr7iq09vH3B7fODJXEBL+TC671oJtjisIusmAYDn
	96Ijbx1e/uETeLW7LzmJMIx2WHrFb9b/Vi1JHZfqKp3IkS5heU63oVu883Az6VSbkpZnBRkw2c7
	oEZFHkCrl9vIpkQVHkJ6jpcQSmps3nprTqRBaKwGIfnPza2hHYEi/o5LauMH+sKlW/BX5zdoytL
	aC4i74Aq+ZzKzEj+DAKPPJQxNZLhrOQFGpMVQsoAc7OO25fyiFYizxW8/IGyHcoof0KhCQlVeTP
	FzrPavjg2txL5Y4fpwAFy0r8YRgZhImAWFPa9Wqh9NiLhBgVqtTNgD5n+xLUMI9MHfh2NlsiJz7
	1lckHpqaqjinpZoN0RDOMVnsPvnRxIs0/xkqfI7lt9Fdu8FKh/x3N4FslGs75ao+0VtPhzsqbDF
	Ry1K50RcyMHoYQzHQNoe/gEQAT8V7/CoNL35VI8s+eJQBbxeMZkuwKUFEpOt+sRDT8jXYcElam5
	nmUSH5HRnEtdJLlp/TagXOcXdJ7V1vUPUN/Clxho6gON5kDQeeSn7gs4YzJGZDcqKKjAB+YJw6c
	FqjTgbg/GhhmuTHteW0n7TvHoPWArwYtqlQGfRYU5H+0=
X-Received: by 2002:a05:7300:d508:b0:384:3123:a0cb with SMTP id 5a478bee46e88-389e3653029mr2868219eec.27.1796997484945;
        Fri, 11 Dec 2026 05:58:04 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:04 -0800 (PST)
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
Subject: [PATCH v2 14/17] rcutorture: Test NMI summary field validation
Date: Fri, 11 Dec 2026 21:56:27 +0800
Message-ID: <20261211135630.1294602-15-kunwu.chan@gmail.com>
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

A malformed summary must fail the check rather than pass.  Check
summary field syntax, sample totals and callback counts, including
decimal values beyond awk's exact numeric range.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index aff3765ab25c7..c07d24824e703 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -76,6 +76,47 @@ srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
 srcud-torture:--- End of test: SUCCESS
 EOF
 
+check missing-callback-count 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check duplicate-field 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2 calls=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check malformed-counter 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=broken samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check negative-counter 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=100 samples=-1 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check invalid-too-old-flag 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=2 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check excess-object-samples 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=1 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+
+# Adjacent integers across awk's double-precision boundary.
+exact_count=9007199254740992
+next_count=9007199254740993
+check large-callback-count-match 0 calls <<EOF
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=$next_count callbacks=$next_count
+srcud-torture:--- End of test: SUCCESS
+EOF
+check large-callback-count-mismatch 1 calls <<EOF
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=$exact_count callbacks=$next_count
+srcud-torture:--- End of test: SUCCESS
+EOF
+check large-sample-count-exceeds-reads 1 readers <<EOF
+srcud-torture: NMI coverage: reads=$exact_count samples=$next_count too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+
 if test "$nfailed" -ne 0
 then
 	exit 1
-- 
2.43.0

