Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808986;
	b=GmsLWrLBnBW/DADFw83vKVR3bRffNLCEp95x8mX6R0plUbyhgkyeXVj0dz/kshi25x73
	 KKU8pec57zMk6hoh+kdFgteYM4ieJ5gcUl7GDEJjWwdFDj1+DuAWjjEbYGlFCpCxg5VP6
	 risjR8f//M6+qeafDkD75FFUCrA1fdn5P+h6KHjNpygajd5lx/ji8V3EDKGroLJ8/pPWk
	 k/HpLXft+S8Tq7IzfVf2z3HO9bSeRH8SrVOgTIh/NqH/ApT2jacN1FUQx1OYlaTOlvPPx
	 0OlT8D2jpChlg9kiONnHZk0k1Xek9d/1PnlDjPzvCYJiV2vuAxIMcR1Z3V3YtzfPrSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID;
	bh=Q0eale0/wKc82rQGv5VMguoKnoXrn0zklsIv5NqHCT8=;
	b=LhXIGVaDmGqg8I++xk1/cnEkRhIsWOB+3gNOMCB+CdSygHIaV1Z2epDz4v9MtOSDw0h7
	 PuxouTqU3egHfuZHE6Q1K7k3bjakLKk8OzQ8gBrGgKxXi7BtD94mt9O4gJXV8NXOPl3/b
	 +x25RX+tTYVHUg8nVTdcQmg9CJ50PHTQ8phHHWk8Zjg2ugoitRjAVXsqEwa7NHQDxck8L
	 48p0Nk9PLvZskUNvDHlQRvHNt+n3c2ECjS/PNQT7R7aUtFHNn3yPb4gi7LvZaPKjnRw2a
	 L25cdXFTF3N4jLBosHxJ2l7sPwvKvzV1Oo6PvULrSfsD73FwMU7vNbLOT/bffnwoddA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQg+4rLa;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62AC606A685
	for <bridge@lists.linux.dev>; Fri,  1 Jan 2027 13:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62AC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQg+4rLa
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso35763305e9.3
        for <bridge@lists.linux.dev>; Fri, 01 Jan 2027 05:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798808984; x=1799413784; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Q0eale0/wKc82rQGv5VMguoKnoXrn0zklsIv5NqHCT8=;
        b=DQg+4rLaoQXgUF93v9GvAKZkcH274YUuReMsvqypye1ZFFizs7nU0GBI58PR+rwyQs
         oFyGNJMjcdL7XqK0EzbkS2eNE0YbyHdKpiwIPOcp4KIcmLOEJ58vVT8K3e/L0kFTaxKa
         q8ozF7BQRD8leL7MvyJUAliqQ9dUC/mFPIkj6TuXcJbq5tPGj+zx+sNfJpf5bT8OeiLG
         7WuRMjhbD2FuEIxBplUM8QetouVFosdRsFjwHvCiSeVFU8cKzbY1X28jnDwfDMKe3kL6
         nq9v1wR3vRxgNQ5/lK7y+BwUqruWMN+7bhUjYSxkJci74GGo5sGzeKqQyppMdi6P3AFH
         WGNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798808984; x=1799413784;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q0eale0/wKc82rQGv5VMguoKnoXrn0zklsIv5NqHCT8=;
        b=hhHjV38T5zjuvL9I9IXA/1o+rm1Iic78Z63uuZ+T+cB+3+ASGihsjsoIN9MxRckxR7
         uSJwAxjcsjpjLFwiSW1XfuC2jFjQFLDaIeScjqNURHBOIvrkCzqKQkQTD1XiW3dMDSO4
         A7BXrV8QrPJhRkq7uz+If5MswFYqwTnkCMooLOUsgkJpsXtQdu4bsDykXzklCEWAwuMC
         hAPpVoJ26GGhoSy6MRjIQiJIqwXCP/T394MBnlA8NguVkFfGYVj7T07JBHkAmOxryXtx
         asxxJ27hn/8K/nJ8vMysb6mE3naSkVubwNAw3EloxcCGlytobs97UWm/iYFQ2Z8refCY
         h9ZA==
X-Forwarded-Encrypted: i=1; AL+hErEO7SsW6jpUKGjtcjmE+dA16jQT3ACTlNWATwALDVaRj6ZXxH+BJHDTvYdFj5L1rFV9l8HGh9w=@lists.linux.dev
X-Gm-Message-State: AB4q+uFcaIRlrCXhL1EKQu7DfTRfs3P3pmBEzpID0tgxC59tQ3z46JSE
	y0gtXk+kAHfWJX0Xije/pQctmSID4g/RCWtfvZYOh4D7hdesfo5i1K3g
X-Gm-Gg: AZFdTZfAWw0QqdC7iKt5BfIzi3sbcHU+JvgHL8i7gvukW7Rtu2NzLPtaco+aLv1bMjk
	iu99uVwx2y+hAaZCE3NP4eWoyOCRntPjQ27fTdJlwQA9EDZ9EZdOqmdS5A65PqKFw7tF2gqM54K
	/rqNpi8a36fr75VCPDjl0cxYMRa2LASi5yuWOedptzr1DPJWnhJguTxH2dq5SZ1zuU0A2xMMVId
	5VqjiVtQqxIrEBuI8+u3nTHnmHNbFVBxm/Y8GpupSF+S6oGrzAI83WC157vnSytN4dnZNedAOO0
	DPDJ26CF97++Dt22RHzyslizVs4rcy+FyHH3JCvkVdJb9yagLrJ0RqLNGD4CkAusxrVLmOb/7hz
	Iz/OLzw9FLbSV37GGxV/fIKz5GBrgkaCFJp6nn+vbquBwDHyPLMmdE2Vvz5ETYib4szIbHGTqLB
	XSCMaRZrkMJldAI7sKmaSf+VcHEw0rMWNnliDR3hyxUSfR+OKpy26OiO4fNHa8598YW6RJSa+XC
	l2hozDM+6sqCpscUr1NhVHz5xcbsKEePFDSdzgMlg/lWLEa8fSA7FoZWivweYWw/0mgoBoH1iz1
	Gf+1qf/r4inz8Tse0Mx8rS3eenRs8lk7XWkmKT978Pc0kggAlPBim25GVQiGzUdEu7gNnswLWeZ
	rcgRjKgiL9WjjWwvadgbylRdXgRF1lUbRJ5UwYfC7dm5rr3lBS8DQWf24u687OIvTG+5JNXkOP8
	MTxefFS09VhWFMLJFwoq3uH6vMMpFNZQNacAKKfv1xVyJWCoBwWzmXQDBUAdkTqRjS/ryZKDxyg
	EXnHcNXR08=
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr514206875e9.20.1798808983806;
        Fri, 01 Jan 2027 05:09:43 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm76856924f8f.1.2027.01.01.05.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:09:43 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netfilter-devel@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	bridge@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org
Subject: Re: [PATCH nf v4 1/2] netfilter: flowtable: leave the untagged pvid of a bridge port out of
 the flow
In-Reply-To: <20261228173811.3078484-2-julius@bairaktaris.de>
References:
 <20261228173811.3078484-1-julius@bairaktaris.de> <20261228173811.3078484-2-julius@bairaktaris.de>
Date: Fri, 01 Jan 2027 13:09:37 -0000
Message-ID: <179880897702.244594.8280532088377062508@gmail.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list

On Mon, Dec 28, 2026, Julius Bairaktaris wrote:
> On a router with its LAN address on a VLAN device of a VLAN-filtering
> bridge, over switch ports that send this VLAN untagged, TCP connections
> stall once the software flowtable takes them: the replies leave the port
> with a VLAN tag.

I ran into the same problem with the in-tree mt7530 driver and tested
this patch on a Z8102AX router (MT7981 with an MT7531 switch) on
net/main 32e1a480465c. Both patches applied with git am.

Setup: bridge with vlan_filtering 1, lan1 with pvid 20 untagged, the
router address on br0.20, a flowtable on lan1 and the WAN port.

Without the patch, TCP stalls right after the handshake in all 16 cases
I tried: software and hardware flowtable, IPv4 and IPv6, with and
without NAT, both directions. 12 to 14 of 13 to 15 frames towards the
LAN carry tag 20. Without a flowtable the router forwards 109 to 125
Mbit/s.

With the patch:
- software flowtable: 155 to 162 Mbit/s in all eight cases;
- hardware offload: 926 to 939 Mbit/s for IPv4, IPv6 and IPv4 NAT, with
  one bound entry in each of ppe0 and ppe1;
- 0 of 2000 captured frames per case carry a tag, towards LAN or WAN.

IPv6 NAT is not bound in hardware with or without the patch and runs
through the software flowtable.

Three other bridge setups behave the same with and without the patch:
address on br0 with VLAN 1 untagged, VLAN 20 tagged on the port with
the address on br0.20, and VLAN 10 on the WAN port. No kernel warnings
with PROVE_LOCKING and PROVE_RCU.

Not tested: a switch that hands PVID-tagged frames to the CPU (MT7531
removes the tag before the flowtable sees it, so as far as I can tell
the new check in the lookup does not trigger here), an untagged VLAN
that is not the PVID, a VLAN on top of the PVID, 802.1ad, changing the
PVID under a running flow, and the selftest from patch 2.

The same case also works with patch 1 on a WE826 (MT7620), but that
runs out-of-tree MT7620 switch and PPE drivers.

The tests were scripted and run with the help of an AI assistant
(Claude); I reviewed the results.

Tested-by: Gleb Pesin <dormancygrace@gmail.com> # MT7981 + MT7531, untagged PVID on a DSA port
