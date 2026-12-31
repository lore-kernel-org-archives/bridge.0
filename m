Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675417;
	b=s8ZFwFJUVT7GHOPpNh0sEDuFpD3J9IZB0UYjKmV6e56O5yK4KU6BRlbcXR9a7fZD+4Cw
	 zLIOKRSICAT2MdiDf36B4MjCQ+P5SSj0J7yCitePGuq0zATJKlXb3qF6PTVe+NxxiSmuL
	 uectvXe80kkExxBccS/hQmpltKOxHZAJwvDr6WNzrzsMrZ6RNqaQBZ3wVCtFDC2aMbPlr
	 lYXMXXw6QewZgsuyBbWhGsaU+E4LGvhF7o74vFO8+1xs8y2sVy7WLywE7zlNs5k0k1kji
	 q8Un5vBWnbHVvLKuO6MctsZtlEMvBQSjnoY/UDtYvS4wmDD9p2haKMLPPVg0zc8HJhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675417;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=MzhfTta5K5rZqq1MEgWieUpnzQRZf4aC0xnqN4G83bU=;
	b=qfUkTisEwy7AVXf3Cs/5ib+gV0Ac2q+meWYUpNcNPM/poVNElj6U510ZtasRB9KJaLhx
	 9jsp6gpEb+PqKiAPnS6y4MEWKZDwYjsx56KpMuRDy+lq46LIjDR51Ey4EPUvSj852Mj5w
	 Fq1C7YXdsJQk6HrCVdk3C6/caI4hpAIaQvKHL2jVQf9b/ZkMkswwFryRAzQeV8ZY+mlpu
	 yqvGWsu+tkwGxu3ducThGUaL7SvsB128Xyd2s+gtaz1oLCdfkKdKeXYgtzxGifRbN6gCH
	 jlfJwvvmqhIIF3Q3kiJ2k8M0iKtLj95YcvcX02W+jyxluiS4oduT4cV00JkeFJNGy5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=YhGKe1nx;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7A5606A31F;
	Thu, 31 Dec 2026 00:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD7A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=YhGKe1nx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=MzhfTta5K5rZqq1MEgWieUpnzQRZf4aC0xnqN4G83bU=; b=YhGKe1nxwp026m3ZzAR93Gjm3f
	3FhSXji9d2rfuzken6RqJlDqcmHxCTlLPmi64iC4W+J+ot6wetl8K/O91G+qW30cgFyKEBlMIYdkp
	yYSQ/KXlTW8gONdoQMd7UCh3axF0K6u28AM4LG6H/SCyBCwURznI8bZr3F0Ba0UPxgFI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xj3dZ-007fXq-8Z; Thu, 31 Dec 2026 01:03:21 +0100
Date: Thu, 31 Dec 2026 01:03:21 +0100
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
Message-ID: <c23ea81a-e34d-4934-b495-ca90ca5af7ac@lunn.ch>
References: <b768de97-473c-4e5b-9ab1-324bc57971d0@lunn.ch>
 <20261230232746.1618-1-sbfmt06@gmail.com>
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
In-Reply-To: <20261230232746.1618-1-sbfmt06@gmail.com>

On Thu, Dec 31, 2026 at 08:27:46AM +0900, Minjun Choi wrote:
> On Tue, Dec 29, 2026 at 11:42:21PM +0100, Andrew Lunn wrote:
> > So if we do need to add a hot path check it should be in ntf fwd.
> 
> I agree, the bridge should not pay for this. But mirred gives the same
> packets to the bridge and to bonding, so nft fwd alone is not enough.
> Jamal, would it be OK for you if mirred gets the check too?
> 
> I would start with only this:
> 
> - nft fwd, nft dup and mirred drop a packet that has no Ethernet header,
>   if the target needs one.

I'm not you sure this is correct. Where did such a packet come from?
Is such a packet legitimate? Generally, you try to make sure all the
ingress points to the network stack do the necessary validate, and
drop invalid packets as soon as possible. That means the core can then
assume it only needs to handle sensible packets.

We should assume any hardware interface will drop ethernet frames
which don't actually contain an ethernet header. They should in fact
drop any packet which is smaller than 64 bytes, since 802.3 defines
such packets as runts.

So most attention needs to be on software injection points. A tap
interface should validate that the user passed a sensible number of
bytes. When a tunnel decapsulates the packet, does the decapsulated
packet have a sensible number of bytes? etc.

> - When mirred gives such a packet to the ingress side, it adds an empty
>   Ethernet header instead. A drop would break [1] and [2], which
>   redirect from a tun device to the ingress of eth0 and of lo.

Does redirecting a tun devices to an ethernet device make sense? tun
is layer 3, ethernet is layer 2? That seems like an invalid
configuration to me. You can however redirect a tap device to an
ethernet device. This is another example of what i said, you can
mirror a CAN device to another CAN device, a ppp device to a ppp
device. But it makes no sense to mirror an L3 device to an L2 device.

> > Does the qdisk look inside the frame? How does it know if there is a
> > header?
> 
> fq_codel and cake look for flows, but they start at the network header,
> which is set before the packet gets to ifb. So they don't need to know.
> 
> > When does the OE bit happen?
> 
> Below ppp0, so packets on ppp0 never have the Ethernet header.

Maybe look into this some more. It would make sense to pass a PPPoE
packet to a qdisc, because it has an ethernet header, and the qdisc
just processes it as normal.

     Andrew
