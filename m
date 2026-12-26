Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278585;
	b=NNjI4Vvcigb0MnHT2RW0A9AK4mhRhhEINwkN4UsQ1ayf5GX1fVGFeZ3gEmv8LGMrXuej
	 +dDCFYaXdWUB35b4KDDWXc3U+z4Iwxepxe+2majXwxk5ghncJzhJ50QUPNv/kshfhnLSw
	 3IwluoV+nWTgueuntj9+vAkWyFDKu26dpQCe+cy7VwTr90Axo9mpYRjXehSme10oa+BaL
	 yXV6sefCCG+DcP/nbN0wHGpPSX2FWWkudghdleP7wP7hS3Q4iDxmeZpttZHgA2Y3TXF2X
	 8qjj/jleP1OJ3lzYTwOI/95HAHdELDxCw/6or44OZTlWYqHpprJNeGU9z/2D4TsTJWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h5h6/NV/Ma3NDZ4A2YDDcn2dcnUrmXkKkWUIDeC5NqM=;
	b=GCJyw//IvW5sh5/oMRQHRrLqmPMXAbaD1a4c/T2pGs2Amo1o8jZCWMM9H5j2JwuNMuMa
	 6HuQfJryoEBpQuA8M0hosaF3l3Hktzd7/YsVR7Jvx6PhN5RLUXqVadDOQu30eomwRzJbU
	 bzHLiGOGaAPsOOvRg2OhPRVc6Mn/+9p6/1P7vKqI+zx7Nb5c697lNIoKIyqF1/Vsd5yF+
	 w13i3TwjYwQUWg9QIWqPxheRFwIRYUWuGk1F1oLPFNXc8Z8Hrddigg5Ue1tJHr6OR+cWb
	 0ETn1NnnGrxroheovgCezSu/QFge6rBlcXcA56xlOHQ++yktxJFsOiotwY4GaumDLjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQgFnorC;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839FA606A31A
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQgFnorC
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f1d18fbb98so27022055ad.3
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278585; x=1798883385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h5h6/NV/Ma3NDZ4A2YDDcn2dcnUrmXkKkWUIDeC5NqM=;
        b=SQgFnorCbZGvDdrrCzg4sipGKfeSWZFutrirIi8ppOR9BROIMZZlMzQytVUU1twSGd
         aTT+CxMQglHNxuoorw4f3/fFDcFMiu+IbkibpFjFojSzCM60f/2wRs811mDBUs7G7a0V
         RT48v5d2+NEbikVa9EifcwyCp4ifudZp60bRLLuFZmvhaE09fUEPFAzAc0fspeLRR3Mb
         8BmuJrPSgxIEqdbRNxjkGRbmVqmXzFy9AH3Z6Th4yeD0S0gFZc7zh8RUL5xrr1EWyjE4
         w8E7zl8d2qYjz3xb1CgPRYlbyyXeewR7awXMNcsIVvXbJCyG5OK9nmhqbV0T5wQQq7Dk
         t7wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278585; x=1798883385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h5h6/NV/Ma3NDZ4A2YDDcn2dcnUrmXkKkWUIDeC5NqM=;
        b=cWoQplsdzuJIQA+YX6XSmqDEycK1zISSl7uxVe56hgkzB64QSRQuyZvwMZ/9OiC68/
         xQXyRi9rWeNQaVm8TgtbJ8EWqAi3LhebKDPyK7Vmc10TGiBF/CRXNRc639zcWqVK5g6Y
         fMOkAiUaauk/iFjigsaGXvjLL6Qm9tZBEZiuyybIlOJUm+1RaRfDEFW7nEfGnr5ReZuQ
         0cE7QjPr1Vh/OE44Ve5NyAA52FnYv456JE/UhT1EF1uCQsHSJIz61/CNEnrEtLgwQtfB
         yiSXj+wVKE+Oj1OTmNeoOwTLPHAhA4OsX7ZxnaHIGby7mEj3m8drAaxQbmfUhBFpaqen
         JSLw==
X-Forwarded-Encrypted: i=1; AL+hErHBGVljSh7PdgIg9/smYvH/+MxpnqK3yKd9JX6L+EWaUp1lOrLylBGgJV+ovR5XwRsQfKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjbzIkzp7Zi+amdJMSmAy0laeKVgr9PhAEvFUAnT+LmoD9dJyD
	yQWKXqJ6L59nbSHdFeizoJ+bjMXG7r8TS6x49w/GA82Kro9t90HCv3Ic
X-Gm-Gg: AZFdTZe+Jf8WbkbE5EvYWLvKSmW7s51pQAkFRRtakiGoAvgHmExRxvsCBndCrbi67/u
	KvJOjD1XbXTWxAikzXtG7Xa+CAECL5B7RqhWaJ6yR6j+G0YWUc+8Jqg9qg4ofbCpQuJueyO/+qp
	73Iirnt4Mwh9sEaci9srKfVqTWM+hHSYqrUPTKw14im9Wrol2TLrL4Idd+q6uZqxkyczPPn03N6
	KtiKtweZ2XU1R2ZpgBUwMvJzToFuG4BJxA/PBYMB0r/GaLLScmRcXu3W46K8uxpo9eJAbv349at
	KovG5Xllo+kL8dN6EThUsyHhf23eBFPvICN4cHlT6AN78TK5JFexugu4Nr1JKs9/6kbcvQzfpsA
	JmdbRuHRgoA6EIK8rnODwYEsWsgrlrMQK/aQUQm9JC6sOaWbC3MlWR8EExmu4fuxk2hfJNzqJ3M
	WLx7i8Mz2gcyTydE/GzH2iaaVD6YTr/loW0OHsM98332SYf+1AUBspPFZxLgGEFXOvQS79Bx3Ox
	ieW18cJfwmsymcWMk4cgCG+Zo/So7mx61Dc9SWgPwv3VU3A3kXOMacjbX4NNGNA2S+BexS+I64p
	lIuPU5qA20pcMdev+mKB7fjqd13gBzrUPkiAngODutP7qmlKrgIyI2+ergucVQ9f/k+HgRBxy1J
	U5SivIaAeOZxqwgea9UaCfw+cTSnGd2zVcaNLUB6spW0oy7/D3Q9B6fBscRAdcExA
X-Received: by 2002:a17:903:2284:b0:2f6:82:fb9d with SMTP id d9443c01a7336-2f771d4aa4fmr123199295ad.1.1798278584910;
        Sat, 26 Dec 2026 01:49:44 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:44 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 15/17] rcutorture: Test NMI console-log boundaries
Date: Sat, 26 Dec 2026 17:48:03 +0800
Message-ID: <20261226094805.1081268-13-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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
index 30cb68094e296..84f9aa3a3e820 100755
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
