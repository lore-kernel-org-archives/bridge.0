Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572497;
	b=QSKmqDuxB6l1NuoreYwVCKqBQYI4pdMoHo2IEIUFYlC8RSW7DPz2vg8qtMNHgkAQTdJ9
	 xsbX97/GoPtjJmGw0jYDwJua6f1w6T2Jj9YkCkJ3RztX0MwCmJiv1Se30OOQwJCr+k2Pz
	 ducMpqfoTtwmZewUUlPkekaeraAC5RZIeeNE5ZBhL7q02RTziTf7dtDj5LJYnCRIJMPKR
	 00MtMMbrncGh1zJzYuc/FEsnOUIKeAiy597t5XjuBA0P9Smvs8NdzqjNQTSD++S2ZFyXb
	 Acbtc9ZSiY1RNrfUHmCPounntQ3pbaXkf2f1EaP+Ae038H/DoUfNC+ttihYmnn9B7gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572497;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=OzP+xyCPjl1151kP9a5Rt5fEr9IKb3tzT+JImYGdSDw=;
	b=G/9rynkQog5FyUh5w/PB3zeya4ft7qYFaEoGVNkgf0dxGE5r4kncymzoppPAp4X5GBvC
	 bjwCAKRkzvwYZrIRJhXmzB5jwjoY2iD/3MlSU2eUZVoJ7wyf5lTU+MqI1nj4ND0DOcq4C
	 hI77zzXizONVGLxmCI08ucuH2asM15+VnItLbBbCfIkSja/TY4IBNl+keslZzHiBYMpsw
	 jmT+TAbsvI1c3WoVJtJfbMLOT2irbGWUSzCRAEwefkhQHIyq8bQfGbAvGn7F0jAu1L0e+
	 sH8zNbTkhhrsAw1yvuhxCt60ct8B80iIeymHZro93Yns7RWm0tIoohFtX8rBgTp6GJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=S5TBnjcx;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E33606A31F;
	Tue, 29 Dec 2026 19:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=S5TBnjcx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=OzP+xyCPjl1151kP9a5Rt5fEr9IKb3tzT+JImYGdSDw=; b=S5TBnjcxa+8oSphniD20agz0Lz
	jGrNc1u7GZ9eFWsSD5RUHNaTLhlNQCQ7B0y8tbKYeaL+3+/MhjPxysfs5U2I+g56jtHyhpMBsLQgd
	lyeZtk0FDLYC4u2bsCel0TS6DBVpNel1VHa1XRetSR1PkKX0MxLNyxeXLsLK1SqOM0EY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xicra-007V2C-PI; Tue, 29 Dec 2026 20:28:02 +0100
Date: Tue, 29 Dec 2026 20:28:02 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>, Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	bridge@lists.linux.dev, bpf@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for
 Ethernet devices
Message-ID: <241b562a-6331-47cd-bf38-d2ee912006fd@lunn.ch>
References: <20261229140106.657-1-sbfmt06@gmail.com>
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
In-Reply-To: <20261229140106.657-1-sbfmt06@gmail.com>

On Tue, Dec 29, 2026 at 11:01:06PM +0900, Minjun Choi wrote:
> act_mirred can redirect packets from a device without link layer header,
> for example an ip6gre tunnel, to the ingress of an Ethernet device.

Maybe a dumb question. Why can it do this?

Should act_mirred only mirror CAN packets to a CAN interface, PPP
frames to a PPP interface, etc?

       Andrew
