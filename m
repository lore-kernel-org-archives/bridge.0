Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579296;
	b=SUqGOPT+9UYlNrDJ957XRNAmrfx3d3aj5ZgoKSBPpU78AhilRdc8v55TUfPs39kLUfht
	 sASZuBl/H7nCooKNPppWHUWvm4NwOX88IsGE/nM+f3PEA/YbBVwm/2QQHzL2Qd1lHwZkd
	 qd3m4xr6KrJ5BxM6xGPh2ruyi4sQZj3wPeBIMkxmfBmQzdakvSUasrRqKdDUI17GEg2/e
	 E6R5/t2g6vYBAhA3KtCggyE6GEQTNQAYOtV2W8NAZvKj0ZQUWgQGu1wbFpNi8Me2euWJ5
	 dwT5rHro8EzXdf/fCYf4Y3VmnU84Rm8wIUZvAqW8KygZ2xtwjzEQsR4xxwEjjJfmPhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579296;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=NVK6OVXqnfJIiwHtr4h722J9Mw1rkVVjeYm9U9Aq+yw=;
	b=JuWLlPrbxuIo2pPriV0GwE8vL4M2PCW6ZIWNjX7P/VCGiKicphTLQIaSU3ZY07ro/8Yh
	 LTEnl+gPgRqeZFdSNpwXGbLCvGnETYiMD+nJ/fmklpaxzvxo9LzWxh1EpclbEJhiT8cpe
	 j5HwaoupuB+yXzI9PkAMupa+OCqDn1paTVhSOpAwQzy24JaE8ev05g6Ww2rFZdS7pvhOM
	 TT4sM7j201HDvjkoWtzSV+H6ulRcW66/K7KAa34RI9V9WrFfl+9SpMcQekF++WC+reeX4
	 tqZacAFy6DIF0Qx+/txNLw2Oq22e0ix21+qnNUgjDNAPMjk3so5exC+eTS66w25QGHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=pSfv6iNq;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA6D606A31F;
	Tue, 29 Dec 2026 21:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=pSfv6iNq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=NVK6OVXqnfJIiwHtr4h722J9Mw1rkVVjeYm9U9Aq+yw=; b=pSfv6iNqp2h9GGLXlLEJqSO7hm
	T6RBhJvfWjenIlJCYmWbRtOz1z42JcQPiCw76VTtn+Kw4DQtqUY4y0yX3JrgqjlsQA2hzUlvyXLz/
	2I81YQ65z09I3xF/jLMA/zdg59vZoyVjPdIl3wP1+8be1JZsYMp2lxtAdWHs/aK2eGJc=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xiedE-007VcA-Is; Tue, 29 Dec 2026 22:21:20 +0100
Date: Tue, 29 Dec 2026 22:21:20 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: Nikolay Aleksandrov <razor@blackwall.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
	Ido Schimmel <idosch@nvidia.com>, Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	bridge@lists.linux.dev, bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for
 Ethernet devices
Message-ID: <36937802-dad2-4386-abd3-ae6bda254f4d@lunn.ch>
References: <241b562a-6331-47cd-bf38-d2ee912006fd@lunn.ch>
 <20261229201838.418-1-sbfmt06@gmail.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229201838.418-1-sbfmt06@gmail.com>

On Wed, Dec 30, 2026 at 05:18:38AM +0900, Minjun Choi wrote:
> On Tue, Dec 29, 2026 at 08:28:02PM +0100, Andrew Lunn wrote:
> > Should act_mirred only mirror CAN packets to a CAN interface, PPP
> > frames to a PPP interface, etc?
> 
> That would break setups that work today. ifb is an Ethernet device, and it
> is also used to shape the ingress of devices without Ethernet header. I
> tested a check for equal device types: a gre tunnel can't be redirected to
> ifb anymore, and also not to the ingress of a dummy device.

Lets just explore the idea. I'm not saying it is correct, nor am I
saying it is a complete solution, but it could be a cheap solution
which cuts off a number of problems. A one time check in the control
path vs a hot path check for every packet.

Are the use cases you quote valid? I mean from a logical sense,
packets on the wire, protocol architecture, not that we allow them
today.

dummy.c says:

        The purpose of this driver is to provide a device to point a
        route through, but not to actually transmit packets.

This suggests dummy is a /dev/null with an IP address. Is there a
logical reason to mirror to dummy?

How does the ifb driver differentiate between a frame with an ethernet
header and without an ethernet? Does it say something in its features
that it can accept things which are not Ethernet frames? In other
words, is there a generic test for ifb, and all devices which can
accept frames both with and without the header?

       Andrew
