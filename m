Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979306;
	b=vhYeE4EcDM9q08zDY5q27b4TKTkh/tDoEdoRLC4etvBWT69ALG2B82ScFWj/tbTErfHE
	 FsYJJRBqHfUYtvVkfroZLaOLWNEnTK4mleuLtu+SHQsIgfwD9xSIntcURo0s2GmdVQP9p
	 iAUXm0wnhiMbcKKM79W1R0xO+o0mWX6dgi1qhQu3qP9w0eIy0AeSQgnugZny1NY1dvkwj
	 VxI40iIKzYiDapqSsBbUu5Qk40c432t70mHAZF7bjhdk84izV63PJ0eAaW0v5FB5PpAvG
	 SxSLJObmCfmcZ8X3AuU5NKm2MBnZYmMrcXqiadMGNZM4U4ZfWjUbfiSxfVTV2ani/JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979306;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=1p3aYrJczZP2PsRGHVQ5UP2ltlv3dwspMzbn/Ii2y8c=;
	b=yHqeGxeCacuvXtdOwfp4I1Jrm5fS6ewzznrVLe1TlXNboLjlYyFHIn+4lkcgXEJYE0iP
	 xCn4AWZUYQf4yKvOJzt37ThGjxz+sCSzwAG/mqSkKF/rdQ1Yxu0c+zSYaPfyl6xZ+FXZf
	 ge3/GQWF2kk3iBHA4DfViUkMMbVvXxD8oh5Wzm6z1fyYLakpK9IkgZB+VPVYstodth+YZ
	 Y4HgiFK7713KLxYL2vFwbgHjAGxQH8IIFygzeuLOKpFEw85zf8rzddH/v9DkMNk+I7Fzm
	 nBg1SZkeE/dJL88waYI/+f7+uSgFQwz3STr7YaE3lQx1LiIJpR9poCXuN+w+BRbmsvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=uB1lofTS;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b="QSPn8O/U";
	arc=none smtp.remote-ip=23.251.234.4
Received: from e234-4.smtp-out.ap-northeast-1.amazonses.com (e234-4.smtp-out.ap-northeast-1.amazonses.com [23.251.234.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC621606A32D
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 08:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC621606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=uB1lofTS;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=QSPn8O/U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796979304;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=1p3aYrJczZP2PsRGHVQ5UP2ltlv3dwspMzbn/Ii2y8c=;
	b=uB1lofTShH9+dC1o6D7c5bTuXAzq1OuO9S4+j2v/rg0TMHW99R/pzbc2hIH/Zlem
	28L8W35So8NDWl0ynEkErGXZeltrv9cefmsONPShGyIfRorCAD/ejmeD6cYjr3IdXqa
	vyzoadnDk9tjOXcD/3sIdGxKP9m+LukbfPKc5K9o44d7PkRM5GPdI48NqA+XWYHj1dS
	+AvKSJHD8ONya/TQNgEg8nMf0DbLWrFhOb6Szn8Ecyu7v7mk6xq373kTQo9XNw+K4nW
	Ug2Seif63KTOamS7xw4dB/XF6rlN1pTPW2AprI3gNzdPPqIl+bgplP97en/s9ikeQLW
	M9HEyhU0/A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796979304;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=1p3aYrJczZP2PsRGHVQ5UP2ltlv3dwspMzbn/Ii2y8c=;
	b=QSPn8O/UPZiS3U4V0lFqxVlvSRE8gmQ4pHfptfiMrO1Y5R16+MNbqxh4Zo84lkeR
	JbX07l4fFuZBNC0cELpcS6WBh0rJ76jwmJXiNUb1lE6lkOHv+G5cIBVu+Pu7PCiQtWN
	hXqtJkDmZ50w/xHujLb0iK5eyk8tfY4aQVBKwMWs=
From: Customer Care <care@chinamailservice.com>
To: rcu@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8C?=
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a26450285e-7fcad302-dbf5-4e3e-af1a-73032aa268dd-000000@ap-northeast-1.amazonses.com>
Date: Fri, 11 Dec 2026 08:55:04 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-23.251.234.4

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-account-notice-4daf.s3.us-east-2.amazonaws.com/account/su=
spension.html
=E2=80=8D=E2=80=8C
