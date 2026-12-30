Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632496;
	b=oio9ImRXXLSaDfBvqearQ4HdaNNCysSucHTYQ3VylenX7ydlNTfzoUiBl8ICti6NqrN4
	 2GQYv9hE7hFpveC1VA+FzI//gxvWX8eTqu4VgyaxPWo3+tFOyHdfFVzRq5Xfi/pMMaQuC
	 oAuaXa73BRrpQk3NnfsJ+W6+sH9gTT7ba0Anbz/bkFOoh/qC1ZYwvFL4k6arsDAqBtWCd
	 9ZL9cXQu4NkxCg1r5djT/olAhEkShWX+Wg+EHCYE9z1hk8JZhuzgSH3ci1+GQQoJ2OHyQ
	 sC0C8cSmt8O1F7c92ukIuDX/VAAAveV+tfai8mFt4dh7GHaMdI9mv1BKtD0bQ9mv0Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632496;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=t4i1hDK0/Iu+8pBc2zYyJ6eBPDgHEfPUz22iTbr3Jmg=;
	b=15X000q3m7ZmXCrBIO0rN5fd31VhuhjxGXRcrmaO4ga2HWUJikE77c2XaC9H77xqrYIo
	 EnnYKHOlJF+zfyffaQrKAbGsi11z+mLftHJt0z5PBBmSY6/ZXNJ69vqbruJG/c9UACRkL
	 anfw/9geDfgKRgEhrcR45e0oGh3NEejNetP42GW1V82sj1g00hQGQkdZ3rB0N2vlqTE8z
	 e520hDZ6nimnBre/JAgHlEkCO3wzUQMzUOknGC9LxIZgnqN9gaR6nJ+4TucwKJ4rwA48N
	 8ISmv2kBxSnVbmKS89RcNlxle6Cl4x+2g+1lio8XeK6XhtE0EhTW+b754SF1iCs7ZGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VetT353P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.40
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012040.outbound.protection.outlook.com [52.101.48.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A964606A685
	for <bridge@lists.linux.dev>; Wed, 30 Dec 2026 12:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A964606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VetT353P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oEjD8ioyuLH5uJlNpurQ/QFEj4mPodnn/VTPC5qyShuKzYOFSxscfjQaZCjqV0lq8BK2TjhoogntEEWqWwR0ObTI9WF7JLWLyZJ/r8s99ITYxi20tpdEdffuVItyYLR1u0UAxMS85ziM1f+HL4DsDSNzMgP+o027t0WR1MiOusyqEV8d6dFGQoGsePyoCnNuxGuczGarBzxFWrsQKrhxt6/dX33RspvC2LcQnQYr/1lRPXvztWKCFjatuZ5F0zB1iWCYfA3i7B4KfmeeyvUU86Jz6MIFWRAon+nlQwTgar+y6yVE3S0hK1buHnMKkDa3e6Tg2wmRXfXpOoV7/GfJtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t4i1hDK0/Iu+8pBc2zYyJ6eBPDgHEfPUz22iTbr3Jmg=;
 b=kXTn1R5t3w3c5hFueClu0NGW7y43/l036PzQYgpkAZVmCLku9HJZf2+C0Nc/WxVUKeH1Z4RUuNeReshbvnfb0szh4zfwB332oOoP9q0J0rCdhLTfJnsCaMyFiVX7y/lgjU/mO3Bq86mfq8JX8Ttcd/9f1MkWM1R+fEaaTt56s/2cf67GC418K2Wf5TDW/t7uX9XVVLqZD3ZP1fQHcUk90z1NHbNXcuVOa9RuLGIL09giUVxah7CPr/uPK6lgnqRSDnCHJcKqLJCmuy38yz/LFf6NPBThpTYuukG/J/jGFkAZVkflVtTmGcfGTHmCGIMDvqodNbt52E+VQg56tGMkcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t4i1hDK0/Iu+8pBc2zYyJ6eBPDgHEfPUz22iTbr3Jmg=;
 b=VetT353PLjrYXknl8D/YjLoLycAL+e/feE4H2t3NsNal7m1D7UXp5SBzO1TwUaLjsWravDIOvNEEGCK8Uns1H4Ki/qVNjCctAUseX72atAhVLw6yHpbf/b/YQg+r+dyho3V6crFYfbd6S042EL8JXtK/6fBfJ7KLNCq4w6BPp14uIzKOGSsOFf3suOZ05W7a+6/At/2VYZAO7ATfN6y+DBif283ryF6cdBfxctnKLbWeD3C9BDaKS8Iag6D3Fn/BLyS1f/7DZVVhN9h3XZlx4N6R6+666jfPCY/rT02rCerppB4T997xnardx16oRrhnsZAfkpecvmrHQu7JSJQRXQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SA1PR12MB999254.namprd12.prod.outlook.com (2603:10b6:806:4dd::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 12:08:10 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 12:08:09 +0000
Date: Wed, 30 Dec 2026 14:08:01 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, willemb@google.com,
	razor@blackwall.org, horms@kernel.org, jiri@resnulli.us,
	bridge@lists.linux.dev, karol@lacina.io, stable@vger.kernel.org
Subject: Re: [PATCH net] bridge: Pass STP and LLDP frames through the
 LOCAL_IN hook
Message-ID: <20261230120801.GA1359607@shredder>
References: <20261229112549.769437-1-idosch@nvidia.com>
 <179863006900.2435140.8931680971187310191@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179863006900.2435140.8931680971187310191@kernel.org>
X-ClientProxiedBy: TL2P290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::15) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SA1PR12MB999254:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a2b4402-b686-450a-0fc9-08df666d91db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|261022075727099003|10067099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	65kmjfrEvlVB6VrwyWWwABnS+AkJUkhMJUT3GDjeLIB1712Sb7Kdtn7+CtrQwdp91ibaIYDJq/2yvvuVoqUloSoJQriTEEVYRTbiUEPc34PPkw2t540ozPI2OGer0RP33ywX9n/BJm5yUZ+R4Chzd5aLO7x7xeFxgXRUff4WKCXM5Y4ozHVukr86yN25I9RUXnliJXfxskoQCyzGjoeO7K4JSg/OVi0p4xi/wtBmPPlAs4OnxKa2DmJomLcB/+a7WY5QNapUxkv9Co5YwF3InE6v2OgIBiZzdRORmZXRZJU2bpFNx+B8XP7l8vBv+WLIMv8kJRjCuu9NIdN7r7S34QeejXCAgN7KNVgRPky+MzJ1Cl1hXR+B0qVpzMcNdHSJOdLcoW1tkQOKHDSrMsx7qEzgtyR2e8BSlz40KKUrnD1DKL7+gf5VqmYQvbfAsG2Cegc7mNDEpv+xQt7i9lZiksA9SkYZKjQi93imRtBVYm/I1Wi4LZRUbFSAv7GergSYlXD4bAAx096s2QLA9pY9I7zZ4lD4HU50F/T/Ng2QZnjs8cfKw2yfwSuN3AXCWePGS0t7LA7O5MMMSmay+HpOhn7CZ3cPShU4uwp/Ehvc75u44e0sH5mhpbI7ocZVMp516cqr42pr1wjCHhr8Yg7pl5LqSuxve4RbQZBYPm1O7q8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(261022075727099003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lFp8IYYaK1HHixGR+GzmsShwqOtJAXR8dBng+TETt4T4j8KcSlI2cAURjie+?=
 =?us-ascii?Q?3QJ3yXEJ81cNMyDZI5Q/IQ8pzWUG5IEGDahZHnF8mXCtDR3KwsKkpLAmUUi+?=
 =?us-ascii?Q?unCxJ0LbjZDFzFes7PV+LvbagQ4E4yUjrgiWGo17IziiKUDFTWNwH+0ZFBsS?=
 =?us-ascii?Q?OFV7UJOUnTU3nt7j0bGcX/PM08NlTJXJj9IZglLXcdh5BItjRiut9LGmcOHN?=
 =?us-ascii?Q?s7wjMowUrbDvtQZLoMyflXK6u66FAsi8BKqgz+brDRlDl5RcLg9lo2Hj6X4C?=
 =?us-ascii?Q?4zR0Qn6LEy+6wV8K8jLo1mPsS2dc4np+LlSOm/grDdnbksSOi8ITycX2awJd?=
 =?us-ascii?Q?DVNlfMTXldY3ZtJ1WBUa9xTG9Hqe1hEAUf/IM9DD3y8FesRcjg1w0jxUOKtx?=
 =?us-ascii?Q?V+zP0JXh4lrJUU/RAc3btRw7tC3t7SWWkeb68t790jeVU761X2SQdSs4z/b8?=
 =?us-ascii?Q?WltU/uR9nYkVwiT0A8EcZWrDOSCq/gHY4wduiDVtBgscUkdBc6ONnQUeLSQD?=
 =?us-ascii?Q?XVmKA4L4A9zM9dvTqlYXOLTQUj1hf4WJKb9xhoXi1rX5mpk8DTb3A/QJS8Ix?=
 =?us-ascii?Q?SuXh3ql3rZXwudl3tzNbMdEmM48FBc4fwFTmO2wNepMpQLd0x0Hfsma2OyMO?=
 =?us-ascii?Q?WGBWbiyfaP32JfzPdb2B1t7WdMGtINV3EJ/qjX/AYa9BQg4PpdXcRmIzToKB?=
 =?us-ascii?Q?57acStDF9lAtOhH7jcttZp2RYh0Nr81fgA4UdSmZDhfJw7k1/F0gBZEgXGM1?=
 =?us-ascii?Q?uKdxVjFlNJ+zxADw/TLPBKM07PU1TPgI/iyySLD2wika+3UnOMwT2/iA6wdh?=
 =?us-ascii?Q?TrtQeA9oFJtZvW0QW4fPNyfDVgx8H3q+uM0aOKxxILux7HaPu9mDanaBvedi?=
 =?us-ascii?Q?xNr+nsuUpJ9LLKbdVk2WifkgAAzSMYTisL51uGUsg9fYrqVaqSpXncl1DlNO?=
 =?us-ascii?Q?i5ZZwCxpcClJ0GTTmqrx9Ul4SdaQCbaGa5vqZis918cNlGq9/l7uaBsbYcC8?=
 =?us-ascii?Q?0RhabxIkoyS01iTrYeYF1cloea08B21WEf4kn1ASOklFEH27GXiMoryQADWZ?=
 =?us-ascii?Q?JNWugUF1cHk+Bna8uFl2Yjmn+P+GGspXog4v6B+/qpn9T3kJMuPrTlm2sI5A?=
 =?us-ascii?Q?xf08wjNkfHJSUwD6ynshv6F3GLhp1NQuDaTcwCE8n4teqeZ3sFq3m1rC6Iik?=
 =?us-ascii?Q?NmXTCiqxMzJHSR7CUUxiJDI1AuIZiF8elNrrzdvaAtLsfsoVlqZoK5IzZRrz?=
 =?us-ascii?Q?lPhKchXQzxC+wRQe9BtX9z5kz+BkwUXGBEcOQkaXZk87RmiSsCj2/FdXSRKR?=
 =?us-ascii?Q?fKtC3HjOMKwrhgIyzpNHl9Ryy9AYQzBSIANaQsawlNoeHt25GpeFpXZEl+kJ?=
 =?us-ascii?Q?uxi5k/TYx9PMu4li58+ouX4lukaHGTHWC1GI0leUXhRQct1FXepFn+dpPIwR?=
 =?us-ascii?Q?OyanScxz1F4n7WNDtmI/Hs1AN1fLHhuAOp+DKmcvy8NuqU60V+fe74MYQKM5?=
 =?us-ascii?Q?bQVNCXgz45N9AuImVfuLHA+Z2huMNeB923f3ywkwAwUrE4vfvNfDVHtfC9jN?=
 =?us-ascii?Q?vcgkCFMwk1inDOZy+02Px46Mdfvk1qbs3QFtllYBfiOxGh69wgS/3qVJJsZT?=
 =?us-ascii?Q?8iIi1fcfFOQd5hPiBDZM8x/3mghqe15+lrAplgE7m7YAPTb5F8Umxyqrflh8?=
 =?us-ascii?Q?Ee8Na58kdEIym5+Z2E8C7ykc8qeBecnqjvO9+d6HJopf4zLQ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a2b4402-b686-450a-0fc9-08df666d91db
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 12:08:09.5315
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +8LwXOF3j0ifvKnIxgmzDln2M59iOKOSdhLqvO/VUfjciY7wx1mrs4S/EHmez1s1SBrsDqQqh+IlsZfEQmyFSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999254

tl;dr - patch is fine as-is.

On Wed, Dec 30, 2026 at 11:27:49AM +0000, netdev-bot+sashiko@kernel.org wrote:

[...]

> [Severity: Medium]
> Are BPDUs and LLDP frames now lost when an input chain rule sends them to
> NFQUEUE, even if userspace returns NF_ACCEPT?

Yes, like other link-local frames. The Rx handler has already returned by
the time of the verdict, so the frame can no longer be passed up on the
bridge port. The commit message already mentions that these frames need to
be accepted by the ruleset:

"Fix by restoring the original behavior and passing these frames through
the hook, like the rest of the locally delivered link-local frames.

Note that BPDUs and LLDP frames are now subject to the rules in the
input chain and need to be accepted by rulesets that drop or queue by
default."
