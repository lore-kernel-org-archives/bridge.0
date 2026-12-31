Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714637;
	b=RLxqKsJIzexYY4v6/8/IruJmA/nAigzRnQ6gbgABjQq1YPeBUyeAOsqTCp0l3MwZgoYP
	 7Tx2rwgdWG3K8jYCjlVd63nMmtp+k3o91nE36x8p8vrd5dBqvGPhtG8zXKwW69xvGh8K6
	 htvtEXRk4u/v+rWEpOrYsLnXnOPyZ1NiHrCknUaLgN0m9ahTr7pxyRCtlJnk3zMN7lt4K
	 PYut+kdpeR0dDMoW+BVADswkILWCYFW2SiKNpwT9s0/3/2sspHWrsGg90wh2OfoovIi9s
	 0HN1AK/vDJRBZlzRCM+HICy44Lv6VBkECwzgvRg0uugEe8GLQwiQQnZprgYARpQOE3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1uaqOHq8Ys+JEuja/lUqcSARdLi0V33mX0iu8x3qP2E=;
	b=t20xTUXZNOPCdq8JkEo/8obsIDIIJltFexI14w43y7m8IuZ10Nnffraj1KEjQGkZTAYY
	 iF/Ylb13sLcr9/t8YSC4SZg4ob9sUH/K5Uxhgwv/8v/hJrTIpkn+wdEC3oZJpap6NRp6/
	 jyCACxA2sdRZ8MDt0QiNi7sjuvU2p8zgOG5feJtXh96Ph9zq/XKY6X/D0B54MzLk6CbmX
	 Do6Ja7LzOeOWDQ84myYLSjJUTEoWJTK/duzPS5HtaxXKf5fqUGFwgmC3ha6xmggEbHIKs
	 M7roNgjTDkFdZkgEhKtnOuypAPOc6nP8LGLi/qn4saWNKb53YxUhfprBF3gEy+n/fUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EbIyiq5X;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB00606A684
	for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 10:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB00606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EbIyiq5X
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a456f1491so187174eec.1
        for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 02:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714636; x=1799319436; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1uaqOHq8Ys+JEuja/lUqcSARdLi0V33mX0iu8x3qP2E=;
        b=EbIyiq5X7wxhT5QfEf3NlK/61v2zmRRr5bwgBzurgw6Y+agYNJx+1Vb89ZApSX9lSw
         TvlqzuMy/iy/fLrJ2IWHWrjvDnYbfrkAh9grTVo0b6/LVzVDWmemppXSrcq0auBF8BRX
         kBAifAQOtVP4uGXtskO3l3el+8clXuKIi6Sz+PSA8LjW98LDIu07lnh/1l665RAk9prO
         Oh7TSOID5R0i7Y9mHM3mylMlV7YGAWCGt7PIIvIwkwclZEMldNc3tKeds7MAs9kzuhmN
         mhQw2xWyBUSSdpOSgr89DgrmtEYd/XaMlq7lMf+IQqXCy4dZGW1bjQm98b0izoWRgbSL
         ERKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714636; x=1799319436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1uaqOHq8Ys+JEuja/lUqcSARdLi0V33mX0iu8x3qP2E=;
        b=wzIzUIAezQKNplheP0Cf2s3Ks95ia9BOtT+qYlswsdShNyVEcTJaf8XuowobI8LB+Z
         TosogB0QEQSDN6y1yTrZJsHpYFKO81sZpyZRa/yEN2mKP/gAjrQbgA3tqSrwJBVyjHFv
         AOdpkOPd6gQuAvzVBqiwSeORh9V9SbIeYflusvBPT2+VUsUOa3YZJg3nbvjMZT1Q4e7l
         3bJVhZahsnlUq5xEF+rWAlBGNREAhbXKs6PLaQlZn8hD/fjHgtmdQiTilsye58QBB4u8
         PDAyhm+rYVrNkCDKDOe1dSL30FUBY62rXlpWRnr6XWtWPOhQiWi7t+PuuQWE5YAfqW4v
         vvig==
X-Forwarded-Encrypted: i=1; AL+hErG+e/eNG7mF+qfM5mP+oCbwZGNAX4kGYZXC+I1qtvsQjuyb52rKwXYW8PWvMLkokB1ST24Ls+8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHUN1ftIT4KAzEsEMHPApEmyD46BOJB6IFzS0G8KJxG2vvdAVdD
	pcceoI0Mgb98ZM022cKOAfMHYQp9bqlcbJhvcCHBRdkB5tquZaRC7fmZ
X-Gm-Gg: AZFdTZd1XpTTXJAp0WcyzOB5JhWo2qtb4h5EUqug4VNf7WbNXicIbQVJaTf3Q2hEMLh
	PYteTy86Yk3CzB624Vg3MG3R9TI24w08p7PHkm/uFWWqOpRdNlxDe/Q9Nbug3um9CBEDntswVRJ
	JyBZMTfZDen8gKeH+rCrmG6+/kXpZghzFUsR3Rs5IOfpM8TOiP/28xqLpDYQBMKWw0r4YlELiw4
	KQSVykV2aL7WyHiD+Q+Tfn2QRvkjLgEo4hO0miTBBsf82c8/JmJ/kuw3ALdCoO8A8MtAmfsZh9K
	jV/4m4lg/uStZUMiSK4MYWRVIXe4W5a1OD0L3DjkQfZGSkZr/vjQbOOraHLrdxl+dSmS/vLtcvO
	ojKnzrrGCtzuq10OSMkKyId9k/Dg/NcQGC8d71Yj49ZK2nQaP8PFNulGR2F+houeiZ8l/VKsrd9
	eibHKivZyCnpNMkx41kUMUn9TMz6Tn1pwn1Qz35fJFsut/YPDAD4ik89SZgJSkdpz5ZgzHE5yHy
	85Zbkh14L/efbETDzhGEpKwyCN51gYFvsxbBUa62WxS928Nk4365ScQdoCWzaVqM+fTcDGdTvKP
	qzytqPN5h6k/+mMyZLhvWCDKqfj0kOg3Z5pASwwzoIqERpdxwFQPWpKbYXtbO3RF
X-Received: by 2002:a05:7300:e686:b0:382:61d0:f375 with SMTP id 5a478bee46e88-38b18205cbfmr46812916eec.7.1798714636306;
        Thu, 31 Dec 2026 02:57:16 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm77259929eec.29.2026.12.31.02.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:57:15 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	willemb@google.com,
	razor@blackwall.org,
	horms@kernel.org,
	jiri@resnulli.us,
	bridge@lists.linux.dev,
	karol@lacina.io,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net] bridge: Pass STP and LLDP frames through the LOCAL_IN hook
Date: Thu, 31 Dec 2026 10:47:21 +0000
Message-ID: <20261231104721.337016-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229112549.769437-1-idosch@nvidia.com>
References: <20261229112549.769437-1-idosch@nvidia.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 01:25:49PM +0200, Ido Schimmel wrote:
> Frames sent to the LLDP address or to the Bridge Group Address (when STP
> is enabled) are passed up the stack on the bridge port without
> traversing the bridge's LOCAL_IN netfilter hook. Only the destination
> MAC address is checked, so any frame (e.g., IPv4, ARP) can bypass the
> rules configured in the input chain by using one of these addresses.

Reproduced and fixed. Tested on arm64 QEMU with KASAN, on net at
32e1a4804, before and after this patch, with a veth bridge port and an
nft bridge input chain.

UDP to the port's address, sent to each MAC, with a rule dropping that
MAC:

                              before                after
  stp off, 01:80:c2:00:00:0e  delivered, 0 hits     dropped, 1 hit
  stp on,  01:80:c2:00:00:00  delivered, 0 hits     dropped, 1 hit
  stp on,  01:80:c2:00:00:0e  delivered, 0 hits     dropped, 1 hit
  01:80:c2:00:00:03 (control) dropped, 1 hit        dropped, 1 hit

A packet socket bound to ETH_P_LLDP on the port, 20 frames sent:

                              before                after
  accept rule                 20 received, 0 hits   20 received, 20 hits
  drop rule                   20 received, 0 hits    0 received, 20 hits
  queue rule, NF_ACCEPT       20 received, 0 queued  0 received, 20 queued

The last row is the case Sashiko raised. It behaves as you described:
an LLDP ethertype sent to 01:80:c2:00:00:03 already gave the same "20
queued and accepted, 0 received" result before the patch.

I also looped two STP bridges with two veth pairs. With an accept policy
one port stays blocking, before and after. With a rule dropping BPDUs on
one bridge's ports, before the patch nothing changes (the rule is
bypassed); after it, that bridge elects itself root, both of its ports
go forwarding and the loop opens. That follows from the note in the
commit message, but it may be worth knowing how it looks for someone
whose input chain drops by default.

With group_fwd_mask set for LLDP, the input counter and the port socket
gave the same results before and after. No KASAN reports or warnings.

Not covered: VLAN filtering, userspace STP, ebtables, br_netfilter, a
real lldpad, and a leak scan on the queued frames.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
