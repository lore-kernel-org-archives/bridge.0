Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584155;
	b=FrHPEFQpwNLkudCqbI75YRQB/hubfvw9iNacmcOwQ0Z6aZXP4okcly8vhAJNkJA6vZL+
	 4L/oRRP5a3PWU/bmFs25qJXti/w8MzW4Ae3jJ7bEGxzN2kEK62xAzuegre3atybVQd3lw
	 UOgq9SpGFvvNpFjOIItZup2j9bGyLto+tagwsVeERLJX9Rg3m0PqjcHFSIWG3IZf1NqUr
	 DUZeGZ54Bi+i0CYzAavE7CgjyCqsZQivm+B5ipUXXtNno75Fa6Tq0wMcL08mXzt1QwE+z
	 TPUPjkTZllMB9aUlg4n6YYoYO145OAfAYS7SsRPsVUc3j94lSbvGJcW2cM1qn8tux7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584155;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=H9SzbIYkC8kZpcO53VVw7mGbYAp5xraZoUVGl6gcbYA=;
	b=RFlE0xj3Xfj7q47aFvm9nzkRonBctWV0OBdbn0JTiyjDHqslddUkP/t8FFCaCKyKgrRm
	 mHryrhwiojT3jvSkkPyOHhhYJASVir+Q2Hb9ZKHXBbsk1+rIYPGuTfYHZZZcWkMBKWdmw
	 RvvZ18076+GUL7vK4eZOioGhWEWLRqS+nCwzPuktPpUWS8PphoHu0FCbOdCn9peZ7u+MW
	 UKUJCxxZg+eOoqBxknsY98RpzVofKBHXEX0Pfm7eHZwOl80Qkz7k8zLggiicP/OEo/mQK
	 2p0t69wHq06uKfVZslLJ/uDK7SZIGrkrOge5I3Kwq1gC9QI8SPjIHVWYASGDQgf+dkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=jdlwCYn8;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F109606A31F;
	Tue, 29 Dec 2026 22:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F109606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=jdlwCYn8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=H9SzbIYkC8kZpcO53VVw7mGbYAp5xraZoUVGl6gcbYA=; b=jdlwCYn8rpWBPp8c6Ws5hSWohe
	ChRHsQNXBmA3QilHALXPSCHB1JeJB0/P2/5kOef5/Yc6kx5BEzkK9hCKhyNX1Lnf+0gZCWtoquc5z
	qvmbhS0phbdnBZ+Yn8bRI6E4i3Y68p/chr4zobCPjfTwrhJ6r+QKNkJhJiiUtcXGZj2w=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xiftd-007W5i-AR; Tue, 29 Dec 2026 23:42:21 +0100
Date: Tue, 29 Dec 2026 23:42:21 +0100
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
Message-ID: <b768de97-473c-4e5b-9ab1-324bc57971d0@lunn.ch>
References: <36937802-dad2-4386-abd3-ae6bda254f4d@lunn.ch>
 <20261229222317.472-1-sbfmt06@gmail.com>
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
In-Reply-To: <20261229222317.472-1-sbfmt06@gmail.com>

On Wed, Dec 30, 2026 at 07:23:17AM +0900, Minjun Choi wrote:
> On Tue, Dec 29, 2026 at 10:21:20PM +0100, Andrew Lunn wrote:
> > A one time check in the control
> > path vs a hot path check for every packet.
> 
> I tried it, as a test only: when a filter is added, compare the device types,
> follow pop_eth and push_eth, and allow ifb. It is cheap and stops the simple
> setups.
> 
> It can't be the only fix, because the bug is not only in one place and
> act_mirred is only one way to it. The same packet breaks the bridge
> (ebt_snat), bonding on receive and on transmit, and macsec on transmit. As an
> unprivileged user in a new user and network namespace:
> 
>                                                       with the check
>  mirred from a tunnel to a bridge port or a bond      rejected
>  pop_eth on the bridge port or on the bond itself     rejected
>  nft fwd from a tunnel to a bond (no act_mirred)      still crashes
>  mirred to a bridge port, filter in a shared block    still crashes
>  mirred to ifb, and from there to a bridge port       still crashes
> 
> nft fwd reads the target from a register, so it is not known when the rule is
> added. A shared block has no device yet when the filter is added. With 2a)
> none of these crash.

My _guess_ is the bridge is used more in the hot path more than ntf
fwd. So if we do need to add a hot path check it should be in ntf fwd.

Yes, we are playing wack-a-mole, but there is no point having correct
code for a corner case which is unlikely if the fix makes all the
normal cases slow.

> > Are the use cases you quote valid?
> 
> ifb: I think so. The packet only goes through its qdisc, and then back to the
> device it came from. sqm-scripts, which OpenWrt uses, does this [1], for
> example on pppoe-wan.

Does the qdisk look inside the frame? How does it know if there is a
header? Some qdisk look for flows, so i assume they do look at the
frame?

But lets consider PPPOE. What does the OE in PPPOE mean?
When does the OE bit happen?

	Andrew
