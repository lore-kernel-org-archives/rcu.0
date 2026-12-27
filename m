Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390922;
	b=IgIqR8Mp2za5NQJHi2FJ8Nr7P07piFYRD77uiXyyyX72zWnXwxNvPa+DdV+OOqRLOoJU
	 k34dts6ygsJ0TgZIzTjKK7C+wkiLYDLKIp5mTViPlU8aNZSvIUH+opl3wVFWakB0I6+Ef
	 Muw/1ifqdKU70HgsfulJcB8Ss3PDx4F0wfZpW4APv9IBQaLHx5W83mksONXliwztMjMrE
	 gWqx15khvdRQpuhLwiWiMwUA6LH7tpzcuj6TDKJhU5J05gCdYRZelJ2u8J0dKVgSBLhe5
	 di6mjGu1z+Nug8oN/4OiOeOyO6OEofVtMFQIQlyLDdk6zNcJULS7c9H6jFthWLOCF0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yo0JRTLb7SGE44x2ROc00OCP4j2T8hAaiNU4+NNbvdw=;
	b=oZlyUROmA/um/sz5usNE5BWnYCs3FAxQjqjt62gO7oLqP7TqNbwN4lTZxC/RTd2Rdpag
	 5Q2otPJyr4gZkFZkVawQsjCQMnhYi08hVrSdiK+fof3u+kne24DTnvPfsgIegm9P4vuIA
	 7mr/qKz7RxeXzuvKTqGkm9/meZh8nqmy1q3gG9RCeKk/TN+5ubnls9US9R/X0s328pTY3
	 ABTgF7eOY9VC53//VssNVv095BT1HVjrSe4BJDMwH9l3hbNGA2JZrLF6Ykxtanqj+NYUv
	 j+wPw9tiz10/lilO/rSXB/WbUQ1lWq/V0nudcvs2wHwPtkulby7glzjjsyj+W6hXEGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvic0NHH;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27902606A31F
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27902606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvic0NHH
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso1710190a91.3
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390920; x=1798995720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yo0JRTLb7SGE44x2ROc00OCP4j2T8hAaiNU4+NNbvdw=;
        b=bvic0NHHrEx3x96IQPHnMjgge+WYfS6hqrBcMzOBA1xdIF7Rvo/vZkKtnMEknSxxoz
         FTbbYCD/uHVnNVjOERDSAOCZ5tOxq7iwmp9tOsivNRbtZYbHU+VPMqdOPsMX5zvAnlft
         fMIBegfB4Tru0IFLcdV0dyWetYg9eNZXa/z0R1JAI0lfeKv30xYbQQu7LQEPMVLCn86O
         VyuCZ8F73/nPX9iERV+bA2n9wa0nz/lEkM0w4u/JmG7na1US3A7xghoGQolELxGiea67
         58RNzYrC5m7wRw6Kq11ynALdvNfouBxJ1sJfiSj4+1/THCBuNe3O/x63CbYImrgzclS1
         2gfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390920; x=1798995720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yo0JRTLb7SGE44x2ROc00OCP4j2T8hAaiNU4+NNbvdw=;
        b=pVIByQh7TQRmQ4aMkfM/kxFzp+xf0nowiPio2uVfHtPZR044VNFWuQ9FkkRVtO+Frm
         7kZLlBQZfru4vP4QITuYXPTIgwtxSa/I8npm9NpjJTE/XPBmTViyQbkyQZ8wWpzfpNvX
         7Ko6iHdJiXUM/NUHB1wZ5u9CdYYGr1G6aRg2Qcsa75y3QLPVgni8AUHXle8hDakWSoCT
         adOrN3Ptsu8TfwO5rcT660qJLsEfuu+dO+Ljqs3kSUMDMj2VFNaEYCmimylbRS196QFy
         0xpGt7q3NwFQlQu6FA1ng6KFhMdVpAOFDTI5k25cx2cxq1o7MogP+hDu1BWYAMJa1uTA
         QJOg==
X-Forwarded-Encrypted: i=1; AL+hErFZPO/h+OyXE3/a5Qlbo34HwALfvOEBEZUkXiLvqd2+x3TbkSoKPIPu077YT3ITEy9Xa9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMSPkS62udcL/TgLasrzZ3O00VZpK1+WN8Znw/MdGi9QQz0MO5
	cnHSTdyTu1o1M+ZQXdQxbNR6ULdP//qImD7UCKMQHDGBkdtPo7lVrYME
X-Gm-Gg: AZFdTZch/HEjvJsxjHhqrZeOACghSp7QRgu781GatjpSSe8d0QLmLnlrsO3QpOLmBCD
	leTWYQ25HkSBXWw+Z065umcUhGqWaU7C73DamfK918Mb230kdOFe4PEJgLyhmngDO0usi2F+ES6
	39WJmpXrqfQ68C4WUzEXL7BXDljC1JEmZaXw7Brwvw2RADHhVnWPenc7UPy0sZY8Tx17voJusni
	yIKSqZw2IIkcp1s9NSz0a9Hyrp8GLz3AV9ojTx+/GomGfIlJnBEa49GxBn61TqJUo3ZLhiFbFFY
	dw36a23d4vkc35CJCT9UiwM0pPNib+6+rkh/ViRB54rC8ZFE4zZRtdzjO2ZiqHKtoalCQ9xEdM1
	vmHzbg8XWOtxxydfnZ2nA9dzsc/YbgjHsgv4outkZFr6K280Nlw5md/BMRSEuqxHIGDXUJxHF0A
	V2cRAJ5fmUycKJ5W0WHQ5HZGPP+NpQmktoVywQ7dzhKGpreYTbgrpsG4QzuJTiVcMuvLVPPuI9Q
	AYLDMxdcORcLydN58CvmdV60YFhakKWSbqbXpuGM4tytOLdcMDx14uHt7CwVSRQnP/OAiwmUqd6
	oHdKf6sAIpig2qv0EKWEqRrQ77nRMFfck9ttMXOaWUgGPj9q4M+MnJ0S8ooNwxKZv9U/Yzc+N/I
	3Sx4UZrKMTGErRE76MIgSzvGwOxyzFbDLdyyfaGTiipBiwUWDI9du+q1kAr3TxILnPw==
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr7286067a91.11.1798390920290;
        Sun, 27 Dec 2026 09:02:00 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:59 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 08/14] rcutorture: Remove the temporary directory left by parse-console.sh
Date: Mon, 28 Dec 2026 01:01:01 +0800
Message-ID: <fd7d29cbaa2c16fb2ef88ae6136888ede6893b5c.1798390398.git.kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798390398.git.kunwu.chan@gmail.com>
References: <cover.1798390398.git.kunwu.chan@gmail.com>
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

parse-console.sh puts its scratch files next to the directory
created by mktemp -d.  The exit trap removes the files but leaves
an empty directory on every invocation.

Keep both files in the directory and remove it on exit.  Stop if
mktemp fails.

Fixes: 3e9b009c168e ("torture: Convert parse-console.sh to mktemp")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/parse-console.sh | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index a6f1625a5996..8431eb509aba 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -11,11 +11,11 @@
 #
 # Authors: Paul E. McKenney <paulmck@linux.ibm.com>
 
-T="`mktemp -d ${TMPDIR-/tmp}/parse-console.sh.XXXXXX`"
+T="`mktemp -d ${TMPDIR-/tmp}/parse-console.sh.XXXXXX`" || exit 1
 file="$1"
 title="$2"
 
-trap 'rm -f $T.seq $T.diags' 0
+trap 'rm -rf "$T"' 0
 
 . functions.sh
 
@@ -131,36 +131,36 @@ then
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
 		}
-		}' > $T.seq
+		}' > "$T/seq"
 
 	if grep -q SUCCESS $file
 	then
-		if test -s $T.seq
+		if test -s "$T/seq"
 		then
-			print_warning $title `cat $T.seq`
+			print_warning $title `cat "$T/seq"`
 			echo "   " $file
 			exit 2
 		fi
 	else
 		if grep -q "_HOTPLUG:" $file
 		then
-			print_warning HOTPLUG FAILURES $title `cat $T.seq`
+			print_warning HOTPLUG FAILURES $title `cat "$T/seq"`
 			echo "   " $file
 			exit 3
 		fi
 		echo $title no success message, `grep --binary-files=text 'ver:' $file | wc -l` successful version messages
-		if test -s $T.seq
+		if test -s "$T/seq"
 		then
-			print_warning $title `cat $T.seq`
+			print_warning $title `cat "$T/seq"`
 		fi
 	fi
 fi | tee -a $file.diags
 
-console-badness.sh < $file > $T.diags
-if test -s $T.diags
+console-badness.sh < $file > "$T/diags"
+if test -s "$T/diags"
 then
 	print_warning "Assertion failure in $file $title"
-	# cat $T.diags
+	# cat "$T/diags"
 	summary=""
 	n_badness=`grep -c Badness $file`
 	if test "$n_badness" -ne 0
@@ -208,7 +208,7 @@ then
 		summary="$summary  Starves: $n_starves"
 	fi
 	print_warning Summary: $summary
-	cat $T.diags >> $file.diags
+	cat "$T/diags" >> $file.diags
 fi
 for i in $file.*.diags
 do
-- 
2.43.0

