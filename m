Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798634227;
	b=pq3gzoLsDzAOXbPJZf5m7iDsVymceOiF+9u9Xw+J0fr3/ozW+xNQ9Mdp9RC7WU5f7DYK
	 Nt99x2q2D9OQn3UAMq1d8uVtEjprFcUgWlDv1LPfO45Pc+1mYcsu5pL/x4fB3IWmRQHa7
	 wqCRs528JeoeSHN4ermQHLV+V5aw3WIU9cYb/te+gxiXyoxhxg28bfMLq1EiN3e2HPrrQ
	 +PKQG1eVyRivY1jz3NguS0kmXhf4hr+y2FnQkCwx4tHGMNwtV1INq0Rz9cSxzlpagYoRB
	 pVSkpAlkb8pPxURveuS/BE3wqjsdOqfeqTNb6Bte5oWmy2+fRDVrEfdMZ+qrFlpXniQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634227;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MdkdDjjkAyqrwkL4ueDA3YTPQRoB6xLnjWdeyBx8qWs=;
	b=H1XnZ7sbYnhmYtxV205y6nGpFP3eMEaBbHIuXGbLteLHV/uoWoxhN2btnaHTvIQxri7h
	 lREf2ZVbBYvVt2Gl+6PTdyXb0OZFJBkIHvBN6jC+YZVOEL0bEP3LqbfkupfxT/j6qFMbm
	 fUSVb5RRftiekPhGLq961oJRX6lhxnxeNDorvRP+XIbKzYd3f1bfZfLrqBtGqhi0S7pM6
	 S8qYirm3NJVEXVBF/Pw6aTif+FWYJiSZ9Y2DLDFVfhRXR6Jfib3NSJrbxGjDB4C+nxGjj
	 GhtMqG/tIZojeqMtNF2/ietNaN8uKOEecingfVLGRAi+NKjqykw5xwPY2l77yro5kbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=E+cmAYjv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.131
Received: from CWXP265CU009.outbound.protection.outlook.com (mail-ukwestazon11021131.outbound.protection.outlook.com [52.101.100.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F95B606A31F;
	Wed, 30 Dec 2026 12:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F95B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=E+cmAYjv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RIe04VGdSq3cg3EgZKtYWcHmSF3IuK6XnxF7MdxhLcydt5n5Ipv6dkyIP5wHLTSdRw9Il0RDD6iZv93pqcrXggB2XFQB3SncpVAe059zUWBmlMxdbSb9qlfnCrF9PNEvBI9cQhnwW7ugFIMRG1aP2iJZFaFpbr8aJ7Ip2ATr44fjYIxFuvLhAitJMb3Fk+OMq87ULzHEJtU7ArzU39hdJUkMvJVYKivHtV9rKFpOWTZNcfC8bT9+YEp0sYlccuFUhTnWd7qz7P+Nz2i4frPmdqb+rxdIOoo3QwgduZ6QZpLjnKFZdFDMldlz8fUJ5262IeaYjV72JtqSYeahNaKI6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MdkdDjjkAyqrwkL4ueDA3YTPQRoB6xLnjWdeyBx8qWs=;
 b=XkfXAOy4/tgKTtglBCzG21OaqzgfIOm8ucbriHhuzpJtYTokxKlSEofxwDSuDtMme2c0G9yYleudCAR2XTuKntpCSpfiO2DgGMmFZIKNDC94AsXfLQDY93ZnoBXlYHWr1Jue7cisI8SZkzqsFghh0M8ImXnvXcvhZ8vr9QyEauoG9iaFp21oLg2tO+UNDGEfg42Pw3MinSvNcHA+DcHfAzfKkVkWQBZjIpXPbim8BE/YYWNSyq4ttR06l5Nog0kt+uvSJOhPDD5or9XuPkOC1sYjewLHztQqUnhqs2iJR17Ou0BhRYZFxxEQFLXHqwZ2Y1sFRAwtEeHeVD4R7aGXig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MdkdDjjkAyqrwkL4ueDA3YTPQRoB6xLnjWdeyBx8qWs=;
 b=E+cmAYjv12eklQvrer6nAbuF1kQh0UJDbNwo1wD4q5rp0sS8LLj5/GjZOwCghXCyzWdBebpPMdw1TLIofaacMTUYZqC7s2fnbVQEt3vddlIDtD46c9aSUFbcoLFx9pFRq+M0iCJWciiQJSbQNm8UhEIaYuc8R0b6JyWWeBgygCs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:1dd::12)
 by LO8P265MB7719.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:3aa::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Wed, 30 Dec
 2026 12:37:03 +0000
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa]) by LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa%4]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 12:37:03 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 12:37:02 +0000
Message-Id: <DNY2MAZE8CTQ.39LI6YIBJ98NZ@garyguo.net>
From: "Gary Guo" <gary@garyguo.net>
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Gary Guo"
 <gary@garyguo.net>, "Paul E. McKenney" <paulmck@kernel.org>
Cc: <rcu@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Alan Stern"
 <stern@rowland.harvard.edu>, "Andrea Parri" <parri.andrea@gmail.com>, "Will
 Deacon" <will@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Boqun
 Feng" <boqun@kernel.org>, "Nicholas Piggin" <npiggin@gmail.com>, "David
 Howells" <dhowells@redhat.com>, "Jade Alglave" <j.alglave@ucl.ac.uk>, "Luc
 Maranget" <luc.maranget@inria.fr>, <lkmm@lists.linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Mark Rutland" <mark.rutland@arm.com>,
 <linux-arm-kernel@lists.infradead.org>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Helge Deller" <deller@gmx.de>,
 <linux-parisc@vger.kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 <linux-arch@vger.kernel.org>, <linux-doc@vger.kernel.org>, "Akira Yokosawa"
 <akiyks@gmail.com>, "Daniel Lustig" <dlustig@nvidia.com>, "Joel Fernandes"
 <joelagnelf@nvidia.com>
Subject: Re: [RFC PATCH 1/4] locking/barriers: Introduce
 smp_wmb__before_release()
X-Mailer: aerc 0.22.0
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
 <09e0c91e1698a864e9bd9dea5aef5439d0677077.1798403086.git.mathieu.desnoyers@efficios.com> <DNX8HZY2K4LA.1ZJXEISAFX92Y@garyguo.net> <4eb0c07c-2c1b-4ee6-b91f-5c34940469c6@efficios.com>
In-Reply-To: <4eb0c07c-2c1b-4ee6-b91f-5c34940469c6@efficios.com>
X-ClientProxiedBy: LN2PEPF00020278.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::54b) To LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:1dd::12)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LO0P265MB4041:EE_|LO8P265MB7719:EE_
X-MS-Office365-Filtering-Correlation-Id: 0652443e-3be4-4206-0f84-08df66719b75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|261223233116899003|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	8O/xFZt2tR8w5nsZRIElZxpSA1BuSBf2sWT7rLpIhEh14vKPuN7qs+HppABAq/XoFVn3vMOTuKZwsQZ54j4E3quzFj4xFBKAjQUhC1WyPXhtQwWq2uIvDQXynllB60outsN8rn9CodfDN8hjOHjvwRIJavTJrSDUWwx2lFbceSN9B41eCNdZJJi9CESGkke+YC05TeWiHdkBRxeWVqVKosHw8D6lUEiNhxt4GJLF/Ql8PFiCXnCy/Gv61V47EMrv9h9dZWyRTEJtotQwjpMu8fDmNrNOS/udhgA1MZqTpDxXwJNm5xOnWqrjz5FuL+9Bp2tOiIDWbW6w1d+LfmKqaz9+AuaEN5yVIA2jNQxrBjaGuqAhZJlrD9efMu3C4LCMVfEl9MNxBp6lOf+XOwG1OaCAJh16gJXfMr3P61bAk9INBD5CuEp84qwGgCRzdICmDPowMB0OyZf2s0Wkluj0nDzcg6iWj7+9iczDMPcrRj86RwdnET4O3yDHFy2l1kqVLBQY45mJ3sKB/7Z17R2l0fClTHLxk2mGOjxCfiAFa8G87A3orglGRc1jQU2qCKBhnYtnQ9Ppkk/c20Uxq/EcgWI3ysBok0UI0SvL58s1bArkQMKSCm5fhJzG81xUt7BwZ1D05jN53depgCUZ6TfO9fTpbzXYgLgDaH3QkewaHk0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TFZBSGU3Z0ZMQ0l0di9EQjRlUDEydm1LWHJrYXloMlpsTGJuQndJNHRnZDZj?=
 =?utf-8?B?R3JJd0taWXp2bWZvV1BaV1puYlRqU1JlYXFGVFhya0hvTTNKNkhEMjMxQ2pH?=
 =?utf-8?B?eWFSdDdvZWNscHdiNllJdzJhUGpIL1U0ZEp0SVVObmo3RmlGRnljUjZDZ1Ix?=
 =?utf-8?B?VTVoY0JuTmJSNDFITW83K3czcVlvRS8rWURLWGdMSDh4aWZZTHJ1N2d6Yk1H?=
 =?utf-8?B?SWhzSjUxNld6ejIyWmM5Tm5YVkVtaEZtSk5vc1pRMnhnZkpZaWxOaEx5bXRK?=
 =?utf-8?B?OUZ5TnF3bUduSXY3QzFSMzZsVWVMcW1sbmUxNU03SjBjVmxjYk9QaVQ1QjZJ?=
 =?utf-8?B?a2dmWENteTBWZlZhVHhVLzhINnIrWEJqWGtaN0lSd3pja24vRXdjRVhKMkZq?=
 =?utf-8?B?b1lmWVZBWUtSNFJoRDhSQ1pMMGpEQk5aem5Xb2tudjZ3U3RDWWp3Y05mdlJC?=
 =?utf-8?B?STNCMnMvRkxYQUhyYUFFbUU2Y0lFTTNnVmxNVmF0bjR2bGJzSzZUNTdsazUw?=
 =?utf-8?B?eTJlRTZ2MmhLTEl1UVZYa2pMandCMzRyWWxMd3lGejhzaHVWUS82MEdjVFI0?=
 =?utf-8?B?ZmlTZG5iZ1ljUUlvL3ZjbjBvUS8yUUJCbHAvN1ZwUStNS0laVE5QWWFMYXpx?=
 =?utf-8?B?eVk4dmY1RHI2bE5XanM3bk55L0o0aHQyWlNtUkxLSkpydmUrSVFLZXNGTC9i?=
 =?utf-8?B?cFJMMjhnUi9SMTdLVVhWMVQ3dWhkbzFjTS9GYmowSWhjd1NWSTFZUXZaVXY1?=
 =?utf-8?B?Z1cwQU5nczk4VkhOQzlzUTMyTkY0OGxuYkY2RXBpYmRNQ2ZBTTBONlNZZnor?=
 =?utf-8?B?dW5NTnl4S3RBNFREWXpTckZkcytsWnU4VUJIamZwa2FXenh5cnhFeDlOc25U?=
 =?utf-8?B?SmlsdmNzakFqNDZFZlpxNDFoRFNNajJ4SldRSXYyY2Exb0VSd0c3Sml1S0xU?=
 =?utf-8?B?bEZBS0pEaWxOYTQyeGg3aDhLY3RHR1pqRlpJZGMzb2I0WHVVOFNyTVFFbjJ1?=
 =?utf-8?B?d3pkb2ZnUnNpY0U1ejRPYXhLbG5CTjJhMFBnaEIvN3QxQ0hDUVRRb0c0aDI1?=
 =?utf-8?B?Q2p5aWRqVHhUR2l3WHpMSXhRbkNGUEl2dGNmVE00QUhReGl4KzR1M0JxTlhM?=
 =?utf-8?B?RXVmcHN2VitCd0NSUnVQUW5KMVlnRnk2MlRmNkdNZG9EQ2FYMk9BN3J0RUlw?=
 =?utf-8?B?djRSYVJ0T08vekhjZklLaXphdytaY2xTVlg4SmROeG1sZ09mTndKS0xaTWJ5?=
 =?utf-8?B?WHBWbkx5eXRHVWlJZDdSMVdqQXo0MDlGVURqdks5L0FlcEJGeG9MRmd3ZzRv?=
 =?utf-8?B?cE81RTEvRng0dkgzK1lXYVJOTzVhTXFNblJFem04QTlpQWVmMmdRK0VXdldr?=
 =?utf-8?B?V0g0LzFHeGxjVmgyeWlYMlJ4UFVYZGNuc05qZ21IRmhqU1BabHZJbTZUb0Fv?=
 =?utf-8?B?OElHZVo3V2M4aWNPbzA3S1NvUnZ3TmEySWhRTGpBZkgweUpFR2ZBTkZjcU9x?=
 =?utf-8?B?aTVZM2lrS1NVZVJwdVlHcWlsNHU5VEZTVTFEMlEybUUrR2F5V1FyaHI5bWJ2?=
 =?utf-8?B?NUVNeXVuYUU4WUdwWTI4V2xhV0NSTUw5aURJNGJvUE9DSlhJdE1uUk9nZ0FC?=
 =?utf-8?B?WlhKOTdkY3MrSkZQWkVTdzk1WFMwYVBqTzh5OWh0WVNWaTRJdXowQUhyaFM1?=
 =?utf-8?B?bXluTldmTnprZXZCWnVDUjVpVkMrS1M0a0Y3cnBJUDVCNmlza1puN1ArWTFs?=
 =?utf-8?B?aXowQjRUTnFQZFhIb2RNQXhQOFNGS1VtN1hFbUhLK2w3WWVhL1NsbEhOZWFp?=
 =?utf-8?B?VjNPaXN6NDZxb2VkdFJKcmtaWTlQYVhSc1kyL3JUQ0phbFRuOUhWRUwzRG9n?=
 =?utf-8?B?UUxaRGtiV20zNVlQbXNtL0lZRUJRRVZyazVJeW9ySkFCQm1GVWpKRXVRaVAz?=
 =?utf-8?B?bGlLLzczVWV1UFAzU1VROXB1NUdJRVdqdU9INUtiQmQ1SGtKUTRwRE15MGU0?=
 =?utf-8?B?WlR2WDAxbWdkMXprV0dINm45Y0FhUWhqQXk1N2EyUXdsa0c1ZnhYS1pkeUpL?=
 =?utf-8?B?WnhLZSsxZW43WDJaTHlCRTRBY0dPMTk3M2lubHFoR1hBUjJKdGtIbytNeE1O?=
 =?utf-8?B?SE5ETmRkSWZUdTNQckRVY2tmbnZmZUlhaHI0QlVyL25UUVJPL2t1YU82cWl5?=
 =?utf-8?B?eEd6bHEvYXhEVFdMcFRlVnlmdk80WVBqZUJ0ZnJrRVJadmduaS9VZ0ZzZ01y?=
 =?utf-8?B?MVk2TXZCallIU3FEdUVnTEpWczBmaHNDMjA2TWpIK0NibXFwWU80c25GY0hv?=
 =?utf-8?Q?LDsF7doRMRPf8vciDm?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 0652443e-3be4-4206-0f84-08df66719b75
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 12:37:03.6657
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mEvi5El/tOKeeStpJ/sPuwBm5HrxAXJToVPFyy+2VnvL6TN8PTX51svZuMkYVnlh12SZPyIBkgQMMtPSsiJJsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO8P265MB7719

On Tue Dec 29, 2026 at 3:38 PM GMT, Mathieu Desnoyers wrote:
> On 2026-12-29, Gary Guo wrote:
>> It looks like what you're trying to achieve here is to actually want the=
 release
>> barrier + WRITE_ONCE semantics?
> [...]
>>     obj->value =3D 42;
>>     smp_release_mb();
>>     WRITE_ONCE(a->next, obj);
>>     WRITE_ONCE(b->next, obj);
>
> That would fix it, and your example is easier to read than mine. But it
> also orders the earlier loads, which this series does not need. So I see
> two separate problems.
>
> 1. This series: earlier stores -> later stores
>
> A write barrier before the store-release is enough. On arm64, this is
> "dmb ishst" before the STLR. The next version uses a plain smp_wmb() in
> rcu_assign_pointer() for this, and drops smp_wmb__before_release(). This
> adds a second barrier on architectures such as arm, powerpc and riscv. My
> follow-up to Alan [1] has the reasons.

Why is the smp_wmb() added to rcu_assign_pointer? I think not all users of
rcu_assign_pointer needs the extra ordering guarantee, and you should just =
add
barrier to code that need this guarantee?

>
> 2. Your release barrier: earlier loads and stores -> later stores
>
> I would tie this order to a store, with something like
> smp_store_release_mb(). It would replace the barrier and the first store
> of your example:
>
>     obj->value =3D 42;
>     smp_store_release_mb(&a->next, obj);
>     WRITE_ONCE(b->next, obj);
>
> The reason is arm64. A barrier alone needs "dmb ish", which is a full
> barrier, or both "dmb ishld" and "dmb ishst". With the store, one
> "dmb ishst" after the STLR is enough. I checked this with the arm64 model
> of herd7. I did not measure the cost.

I think in general if the ordering effect is all previous op of a category =
and
all subsequent op after a category, then it is a barrier so should look lik=
e a
barrier. But yeah I haven't measured the cost, so if the perf difference is
significant then I have to take this into consideration.=20

>
> On parisc, it would be the ordered store followed by "sync". On the other
> architectures, smp_store_release() already gives this order, as you noted=
.
>
> It would not promise an order between its own store and the later stores.
> On powerpc and riscv, the barrier is before that store. The name is open:
> smp_store_mb() has a full barrier after its store, and this one does not.
>
> Would this work for your users, or do some of them need a barrier without=
 a
> store, for example for DMA?

In hardware messaging passing scenario we actually to have DMA barriers, wh=
ere
currently there's no marked access, which I don't think should be added (gi=
ven
most archs work well with barriers, and I think ARM STLR doesn't allow you =
to
specify OSH, and also they're not very composable as you'd have to add all
combinations).

Best,
Gary

