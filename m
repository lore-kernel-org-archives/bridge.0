Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.117.36.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161517;
	b=rUn2bWWE4kk9q/ReEtLaIzXEbA/V9i9R5+g3C8OL+ynEQTxYzhIKDYFkejcaTu7tXzU7
	 SciNWlB3nEvk+buaBc5WJRA6xB0brPUqagoMK7Q+ePIBTopAa0boISkVoBwgUHT8ho3aM
	 N6pYuTVG31z8SLww7OCeEMrKsxcmZK4YopwJHZkM6C9kdJcsdJT9ZT2VoTZCcH8ujBF+0
	 qdAogVRYoc4a9gAu6vG3YISVlGU1CKkc4MreQrV8solDrODWgMy/pl7g6O4TlrkY2uPdT
	 br0TJ1pYmj+acgc0vtwtvYcl/9SK8vSlfpP7W9QXtlXDrNwno3UBtjq3R7NUoLuvC9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161517;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:Content-Language:Cc:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cmfvfQyeFsserCibFQtWlPcz/kxAFcjtVttF3SHvu1M=;
	b=teJdOtgUIIAaB7P/nmaImkOWlJmbPq8lpdsJBl3QvKXIR1jKSxt1EJABOx/RRyr9ySMt
	 CHzrpT1WgGH58ydJQ0vdyDzyOJDmKJa67rx6rizRRcIWvfIBhSAYJOeoyAZm7cXVZGR3y
	 fsDfpK4tl/qock2NsYsxcefCIIZfYM1xnD0RiCLim+k5cM/wnFg2FeYO16zm6AAjuR5PD
	 jSm6bY5xWk7nnhmuOOSqmU/QFq6rc7DaIesjRpqFV//TBsxoOaU/gElEtONtID0psyjOb
	 4thZo+Mo5b1RPKBrRStmDNEGUbk4R9OTbBSkePmOfYQP9LRUQPTYXZDPk/P62lUTG0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lacina.io;
	spf=pass smtp.mailfrom=lacina.io;
	dkim=pass header.d=lacina.io header.i=@lacina.io header.a=rsa-sha256 header.s=mail header.b=bw1HtHF1;
	arc=none smtp.remote-ip=195.117.36.56
Received: from lacina.io (lacina.io [195.117.36.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD1C606A31F
	for <bridge@lists.linux.dev>; Fri, 25 Dec 2026 01:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lacina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lacina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lacina.io header.i=@lacina.io header.a=rsa-sha256 header.s=mail header.b=bw1HtHF1
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=lacina.io; s=mail;
	t=1798161513; bh=cmfvfQyeFsserCibFQtWlPcz/kxAFcjtVttF3SHvu1M=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=bw1HtHF1EnWfJtpSGvLPAJik80M3fHG9CcG0KyZVUoPdOOAMGRyzKNGWHITZ2Q5jO
	 IBx0ZJU60psM3Ggia8ScwvVfLyCVfsHcscx2gaS+OViVqSWoBuepByGejMX2kkLsUt
	 JoN1+GGO5UcNbEHtV2+APfPJOY2WbaYgFRRMe5YU7uMyL6/0xjGsjjfKa43NklCmeq
	 TCynkqU6lw6Kbpdi7yJPRCfYMyJh20cHdDpMROcAoKkYaLqP5QjFvl4bNKimH+doUV
	 B6q1Mad7Ivs0rjtzRrNPfRyhI2jAJAzbr6TDC7Rhfg7jz5rOrwKbJM6/Hm7xwdHXPG
	 wrZKr9X7Jukpg==
Message-ID: <aa61a49e-0204-4211-a720-d4b7cb5aa25b@lacina.io>
Date: Fri, 25 Dec 2026 02:18:32 +0100
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH net] net: bridge: Run prerouting Netfilter hook on
 link-local frames
To: Andrew Lunn <andrew@lunn.ch>
References: <d19f5b56-6545-4b7f-a74c-01493598287c@lacina.io>
 <a1694369-b67b-4e30-8895-69d172de50df@lunn.ch>
From: =?UTF-8?Q?Karol_=C5=81acina?= <karol@lacina.io>
Content-Language: en-US
Cc: netfilter-devel@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Nikolay Aleksandrov <razor@blackwall.org>,
 Ido Schimmel <idosch@nvidia.com>, Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
 netdev@vger.kernel.org, bridge@lists.linux.dev, coreteam@netfilter.org
In-Reply-To: <a1694369-b67b-4e30-8895-69d172de50df@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 24/12/2026 16:33, Andrew Lunn wrote:
> Please could you think about it from the other direction. Is the bug
> in the documentation?

Yes, that's one of two possible solutions. The code and the
documentation don't agree with each other, so you can either fix the
code or fix the documentation.

If you fix the code, then some user configurations that depended on
link-local Ethernet frames (such as STP or LLDP) being excluded from
bridge-family prerouting hooks might break. Conversely, fixing the code
will unbreak the configurations of those who believed the documentation
when it said that "all packets entering the system are processed by the
prerouting hook".

If you fix the documentation, then you leave one additional edge case,
which people could miss, making security that tad bit trickier. In
particular, now, if you want to filter all frames entering the system
through a bridge port, you have to duplicate the same nft rules in both
prerouting and input. It would be handy to have just one place where you
could specify rules for all incoming traffic, no exceptions, just as the
documentation promises us.

> Logically, link-local is never routed, it is link local. So why should
> it be processed by the preroute hook?

That is a good point. The documentation doesn't agree but the name
"prerouting" does suggest something that will be routed.

And it is true that no "routing" for link-local Ethernet addresses
normally occurs because their "route" is already predetermined - it's
always "input". (Through, they may be later routed by the IP stack
because IP packets with link-local destination Ethernet addresses can
have any destination IP address.) But on the other hand, the stp_state
and group_fwd_mask settings on the bridge interface can force the frame
to be forwarded. Can that conditional forwarding be called "routing" or not?

For comparison, I looked at how link-local IPv4 addresses are handled
and, surprisingly, it seems there is no exception for them in the IP
code. They are passed through the prerouting Netfilter hook and
forwarded just like any other packet, which directly violates RFC 3927
[1]. There was even discussion about this on the mailing list a few
years back [2] [3] but ultimately last year there was a patch cementing
this behavior as intentional [4]. Link-local doesn't always mean no
routing, in the kernel at least.

So... I don't know. This is a bigger mess than I initially thought.

The only thing I'm sure of now is that my patch will make firewall
configuration less tricky.

[1]: https://www.rfc-editor.org/info/rfc3927/#section-2.7
[2]:
https://lore.kernel.org/netdev/1277227295.3057.697.camel@edumazet-laptop/
[3]:
https://lore.kernel.org/netdev/20151203.143531.282555789343463670.davem@davemloft.net/
[4]: 5e0b2177bdba ("selftest: forwarding: router: Add a test case for
IPv4 link-local source IP")
