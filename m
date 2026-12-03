Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.103
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299355;
	b=xYWhRdrkhZmKWgkKMv205eR89BYTzr8h0H+iKCiv5koSytXTZg5CL2VUvqCdfHmnE3xo
	 eM101WwegLVLiDjVmjlbSslzbY5CknjLNpjeLfzaClua1hDiH1IJTcOC0wh8dB1rlU7nt
	 0dxnNLCOd0hEJgel710h9OjZkOf3byqtIxqO4mVwpi2++SYR3enA0Z/VxwQE78quIFRPe
	 Oq40rF3xdUDIsOgofZWA6/5Nm3WT2yVJWtVE6Fu4ZvjjD5ENwFNQ7f4Wd76gz1bZ1ViDt
	 vs5c1LciYJVwX9gLc6ysrDIKzBb5hc07W1ZfOvXjdTgMqSboUUOVL0ZUMPqex9bFltw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299355;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=/mB/CXcofsWN3CWiX23+BumKvW3h649gpiYcT0ag4E8=;
	b=SAX3QB4XzB2lySRR11glFBXrlU5D5HYLjwmSsrdvGsAUdgOj5EpbzY/IrJckA5j+vDo0
	 KwHGK2/MaeA+DqjoRVt1/LPK7+tkRM8XmolZ3GdtOHGWKEd13yRbmbplsHtJnUtQtNEXf
	 gRX+kD1N4vviVac4BnU9OTF63S6TFYRZoaEtrcJVDNFxtK5FdrqB3YbzCkG5VYfotgtxC
	 p1xz+7TFS5vj9HEzziRYT3FWOFmz3MRkJfUd3htVfP8FaYEmO+CgLTab0ctIApO3W2Z0Y
	 RDC/teJvA24ALw536y9RDpFJoBgpvG7E+HgKv+PPi8w2gWUqEbEn+enB1/NIa11dWFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=BMrX3sG2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.103
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021103.outbound.protection.outlook.com [52.101.95.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A491A606A322;
	Thu,  3 Dec 2026 12:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A491A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=BMrX3sG2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=omW4tlefF/4XTCqM5v9UC/Kp4eBDodKDCpnUnmZBkICxpjm97f2ytvMtNrDKQGggK9499EPiKpU/7IG6YCkUK1KlMbsZThg1DQmYV+yGNR3VsLfRTaTdUouHZkLKkr6VoZtwCMsbLmpT2nabFfOKgSeAw0tbBOf0eV3dMVyMUpHucQv2AGuO7Fiqf0gPt7BZyEMF+9YIYIfMoghPo1vSpVVMiplH3/RW5FYxZv7QnjVTi9hFzqzu3YnrsUFbmY2fhE5LlTtqFCnWBmRyUd0+ewPUs1a9FQgcJGqe8DDKgs2I2UsKI6qlaoF37K60bIndfjpyKsg/n6UWKCMsPUOAnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/mB/CXcofsWN3CWiX23+BumKvW3h649gpiYcT0ag4E8=;
 b=AT0MrTaYEBkC/1kmmKKj+lDWgYjmEGngOdKAZX3bqruFX7WbLIhlnIr5de/f43wl0fDi2IeybjcD3N5gM5qcwAxmnIDDCIvetkLOGhkJPcE36EuZd/jL9WebZa7/q2fu0Ahbysxg1eTuqNb/iTB10ClZr3jHvZ5qawgcwog5BqJ623yrUR905AAL+pc4NlRp76xoxOeQQ6wWcDzS+ivjSZNcqHjyRbgUjnrrzThtATiybA7hYR3ivjqdS5HCPs0uWtL8uOCSwX1XnYVaPgZzQAUizZ5uNrdNZ6xDy2RltuEjbdTIgWwnCNifLAPtIF+34utoq5irEV0xZ9QgV0m0OQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/mB/CXcofsWN3CWiX23+BumKvW3h649gpiYcT0ag4E8=;
 b=BMrX3sG2xjIO0HFDhacYm5lEXyNqrnH2ppkpV8UWcTWRvxyTwF3w1+9n3tDgRjykvajFO3PlbIid8JUE9+aiqzcXquRcE5xdU80sQrDFy/J378qo+c8iYCJBvhj8UmEooSMwSA7lIgQ13FG+i/sRosvYcSu+zlsPCIx/h38A0/g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO8P265MB7872.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:3ad::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 12:02:31 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 12:02:30 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 12:02:29 +0000
Message-Id: <DNB2Z5056BPT.3TWRDB210VK0A@garyguo.net>
To: <phasta@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>
Cc: "Gary Guo" <gary@garyguo.net>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Danilo Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>,
 "Frederic Weisbecker" <frederic@kernel.org>, "Neeraj Upadhyay"
 <neeraj.upadhyay@kernel.org>, "Joel Fernandes" <joelagnelf@nvidia.com>,
 "Josh Triplett" <josh@joshtriplett.org>, "Uladzislau Rezki"
 <urezki@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Lai Jiangshan"
 <jiangshanlai@gmail.com>, "Zqiang" <qiang.zhang@linux.dev>, "Lyude Paul"
 <lyude@redhat.com>, "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>,
 "Boris Brezillon" <boris.brezillon@collabora.com>, "Yuvan Shen"
 <yuvi.shen@outlook.com>, <rust-for-linux@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <rcu@vger.kernel.org>
Subject: Re: [PATCH v3 1/9] rust: rcu: Add RcuState
From: "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0
References: <20261202113914.1660411-2-phasta@kernel.org>
 <20261202113914.1660411-3-phasta@kernel.org>
 <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net>
 <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
 <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com>
 <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
In-Reply-To: <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
X-ClientProxiedBy: LO3P265CA0033.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:387::16) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO8P265MB7872:EE_
X-MS-Office365-Filtering-Correlation-Id: a16d35ee-819c-46d3-bd61-08df51354eb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|7416014|4143699003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	Z+m8HWjMwz0JCdh2/h3VnKwKmjdFN8Ad1vUB4zZB106MInm7S3a2LFlPvRcK1U8/rMDrPcsBvKaEMJQnPHH08rDCZSJnPgCJAUcNSlaHVzZvn0ZpwmvofQlc2WOCPw76XWjKyj4SaQcwtPOe8pEPN06633GIkAIOB1Rizfz4noekrJZ16qVaAEtENN8WExnYZ9vrRsAUJqxQp9A12ivuLYlL0Uak3ROz3h3l8izu6SLd4mpn0PL//iCeF7GERBVc7tY+Vg/8rIKAnQI00my+8UwQez8jM2A+HeDQdI3QcfuOSfWZGhQHiVUzeB+pQhIzhxuzlAgHA+EoWeodxOUba2wx4u7oZ8x6Fj9iA7/D8talW9Fq4o23aadTvd8dwX/+XWZiL+5EpawURI7Iulypi1F6b836BRlxJyeGyy9+r2Y2aq9NDXDA/M4iMkXU5Fu9yOVGII1xv4ifmIksMccJ6lpU4M7ZHyfwF/oJOExYruldY/kIw2W85SlQW6x13tvX8qoAvgFQcfL54h0b2D+f6SsCyk81HyEdT+1GaXygb0VYSWmpZts+NkvluHeJhHo8vydE8wf3WQHURXK9tZYvBKiiQApvj7YIbcWmVPYuEAkKwNpSrU0SY+aXlHdKMGdCR8qH9C0RczKUUMXaqAkc4dd7pt88Yu8hqa17T6/KXkM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SC9GS21xaGRPU29lS3k5ckx2dGFab29Wcmpsd2djL2g0YkIxMjRrZ2hHVFZW?=
 =?utf-8?B?RzR5bzBFMlNxbjVHVVdob0ZtUnRMQlQ1QWZvelNhcUpQQ2xoa04ybFVCVVl1?=
 =?utf-8?B?Q1JQMW1DRjV2amtORW8xQ2VCQWljb0prdzBoQ1BkelE5ZCtBWnJ3ajdEOGN5?=
 =?utf-8?B?Y2x2ZEphbENrc0h4UkhBOWZPaFZIb2gvMFBmak04UlFGcVVYOVQ4elJ3MWFo?=
 =?utf-8?B?bDJESUlBUzNEclpXUWNJVUduYndNK3Y1UjlHK0owMHl0YzZ1SHlZM2ZtK3pL?=
 =?utf-8?B?by9iWFhwd2VCWHJ3V24yVE1LKy9vbWNEcXhzMTRaV1ZuK3NtVVRnYkdkTFB4?=
 =?utf-8?B?R08yQUNiOWZHQ3ViWDYxUjdWOGNJQ2ZwYXNhR2VNdUl1UndoT0ZQQWhtZW5t?=
 =?utf-8?B?dm1pNnlTREkxS2J2a25WTUtBbWdycjB5dXRWbHhDYmIzbFF0NGhzUHpua0po?=
 =?utf-8?B?NTd0Y05WVEJHaDIwTjNsNzFSS3FkT1d0WE1qZ1lxMXR6bGcvTG1kTTQzSENL?=
 =?utf-8?B?WFVsQmlpdFEzTFc0eEVCTTcrdVR6NnkwK3dvMkpjd3Q0Zk55LzlEblFFYWQ1?=
 =?utf-8?B?L0RXTUVDYXNLT0hSeFpibmxHRW5lMjVUWTlnMFRUYWlpZEhrSGZFRnBva0Q4?=
 =?utf-8?B?N1hNT0hlamNiWFhhV0ptVSt4M3ZYMkNrT0hqcTUydmVQeFJQWWJWVEs1d3Z6?=
 =?utf-8?B?RzRrcjM1NElDRzI0b2ZoU3FZZVdGSER0cXNHRnpEanYvbGVZQWlrWUFUYzU2?=
 =?utf-8?B?YWp4cFhmR0hkN1pjZmVGN0pneHJhRlhtNGdoLzZxOERwQU16by91UkFsU2NT?=
 =?utf-8?B?Y2ZFajRmUSt6MllLNnd1cE5QOVBScy9VMmw5d0hsaEZMcGloUHgwZmQwK2ZC?=
 =?utf-8?B?MDdpUjhkUkh0TTU3OUdqdVBPWjNqMUVLb1ZvUnM5czhuWHVrZWRhdjluSUJX?=
 =?utf-8?B?Zk9oOXBjbTlyM00rUDZNaCswYVpuWEFZSnMyU0tMQWpCWHFjQmlWdVhDZnJp?=
 =?utf-8?B?bnNLSXpyVEFRM0pLNVEzV3pHTGtJdVl2OEVEV1k5ckx1eExHWXQ5Sm9XR2Ix?=
 =?utf-8?B?dGJIbmZBMkZ3VUxCWlRsQ0FCTHZORXc1ZjU3cU84UnFnMkdVb3pwak9oWEdV?=
 =?utf-8?B?TnR5d2lLL1hlWU55ZnBtcWNrTHEwTzFLR2N6R0JEUHgrVS9YSlhmSnJsUXFJ?=
 =?utf-8?B?dVJjQXBZaFd1bkNla0xqTzVheHN6dWVYVm9sUk9nYXVTNlIwai9jM3k4cllY?=
 =?utf-8?B?eGE2N2U0VnBPMDBYMHpRbjA2dUdELzF2anp2b2Y4YzVHRlA0eW5ib09KaFlE?=
 =?utf-8?B?eEhDK0tjK2F4RENvNGRqTmdYRWRiZkY4L1JLbXo3Ly9NUkxNRHdXRVJmR091?=
 =?utf-8?B?RnZCeFVxSWd5aTFPVGtJVUtPWTBDYzFmYVk4aGdQUmpER3hWYTNXN1NRMVRW?=
 =?utf-8?B?Zm1oemNmZXB3cG8wS296NFJWaGJ6RCt0TU9leEsrWjN4d3R0QllUQzZkbm5O?=
 =?utf-8?B?THE0M2xhNlBBL0VHbkt2Z3RlN2hLQm9QbmY3dGpqUjFYdHoxellqcndETVBN?=
 =?utf-8?B?ZTRDTjdoVFVRK3VLOGJVS0MrNHhpNmI3Tlo4QnVpWnlwUHVqdUlBeVhaSWJX?=
 =?utf-8?B?OFRZcEUwT0VMbUJOdTFMTWpWbTFVS2dveHR6dHVkYklsMTJFMTZTejQrTjh2?=
 =?utf-8?B?alRHWjF6VFFZdUtOd01iaUNPSWlaWGl4Mm9tOXBDRVl5ckxhVW1DcjJ5L0dy?=
 =?utf-8?B?dlVvRzkrNjh2a1dDZjNiUFdHK2MzT0pCcjN5OWRUMmV1SU9ibDR1anRjaUNG?=
 =?utf-8?B?aVN4ZnJmN3g0Z0hlOWlNNkN6WXBXdG4rbjZXa01zbFdobEZaMjhUT3duVlp3?=
 =?utf-8?B?b0t0VmlxOXI0NTYydUJnekMzRlZtZ1hOT0tZYkhsUTAwRUR0d21lUTkrUlAw?=
 =?utf-8?B?cjVqcHdVV0lFSGVzN0RZdzVtWDlwMG5VTmhod0d4SHBwNzFGSmtMOVJlOTYx?=
 =?utf-8?B?RHE2dVMwM3lEN1FpTDZhamNLek9kWnc5dnFRNWljNmJzRUFYemVGNDc1ZU9s?=
 =?utf-8?B?MWVkNVlUZDUrTEZZWXJzMll0VHJsZEpvSFVVRy9wRm5rNmhkbENGblpiVytp?=
 =?utf-8?B?MmtTR3drb01WL1dvVVZLMUhiL3RTa2pBWUpwTERQWFVUTGFYd2NyN2tHc1lt?=
 =?utf-8?B?SXNSUEpwME1GQWVZU2daWlM4bmpBS2krS214OW9ZN3EycFBjdHRSSlRncC9N?=
 =?utf-8?B?SCs5TTZmMnFuSnZTa09ZbHlhYVhXak55V0k3dnVpTHdSc2w0ZTBhMVI5MlJm?=
 =?utf-8?B?M3pyMFpaSEJBdmpLV1hub0pBSVRLVTBRVStQNGJKS1J2TUU2RFBsQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: a16d35ee-819c-46d3-bd61-08df51354eb2
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:02:30.7219
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hb0f7vGBVUvlQ6Pc6eOBe2T6CCAZDqV4nOhxfh/tOvGlhkqS5C2hI1J5Va544OSbWIYluOycF9i+6P+KRkp61w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO8P265MB7872

On Thu Dec 3, 2026 at 11:14 AM GMT, Philipp Stanner wrote:
> On Thu, 2026-12-03 at 11:41 +0100, Alice Ryhl wrote:
>> On Thu, Dec 3, 2026 at 11:26=E2=80=AFAM Philipp Stanner <phasta@mailbox.=
org> wrote:
>> > In C we spent years explaining to people that the compiler should
>> > decide what to inline, with only some exceptions. Yet for Rust we shal=
l
>> > decide ourselves. Why?
>>=20
>> We make exactly the same decisions in C when we decide whether to
>> declare a function as 'static inline' in a header file, or as a normal
>> function.
>
> Then why can't I decide that foo(), despite only consisting of three
> lines, is a slow path, unimportant, can have its own symbol and does
> not have to be inlined?

Why is `status` slow path?

Best,
Gary
