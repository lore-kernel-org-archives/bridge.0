Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564169;
	b=XlFla/IWi3mnx0pH9rG38Z33VRCKvqunUqPnHQ7jMi8asDBZ7Q0WAcFEXfXW+HqL4GiA
	 TsEwUUJGjk6EkEKx1bVxSbrDZvzBVf1gEFE77zzc4fJod37c0XAnoNhYTp2uXBK1gKT/l
	 N7zzDXF6uJe/KIZI81WfLyAdVXBO0PLnFj3q+qBYEh4Zct9M80bfaWN41Pn7ujRdlN2OA
	 2HxqSLeECs38Csksmj2YiROgqplAXoPsQha/EdWNshiFfaWoHd55GIpvSlyCWzjyn8J5g
	 GM6Q5CUhf2CChc2WOux7xREuyPOPrXGqFb2aL+RBcvCELD1Hg4m14VBcRmJqqc+p9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564169;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Srz34Q/VNsFBznc0NNjU1ahlZFNuFGcEP9MrbaY7+Co=;
	b=zvgUYzume6O93G7GENvtAQcP5U6eiO7s60BIdhT+XDA5Iv1MrEz3AV0V7rNKO++g0duZ
	 xG4uIhyppRzQxYOeiNqa0h16/cq6FHLaUsLVqjavGTzSX/jp45ZaGnsmmIotId+1bKjLQ
	 KtqcKoqHPK51aylrG5Q/WQzXehdZTUyhMvLl/wcsiczRGrvcT4Ew4WKnrlYovgISK6n+F
	 UMM6l11jRr8pz83rSGPDgq4/nEFJO6KuRgsrw5bKv2K/jfFfwv7c8hYIcbq1xZwqkgJyG
	 hQda1xG2iY+5Md7P/7IOwRqCa71QQJvdXZgNUb1wL+JmmBWD8hVzjoyg2xaFE2qFyog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=qiB4qqPk;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83616606A31F;
	Tue, 29 Dec 2026 17:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83616606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=qiB4qqPk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Srz34Q/VNsFBznc0NNjU1ahlZFNuFGcEP9MrbaY7+Co=; b=qiB4qqPkDP3Nc6KnkJizA4jEk8
	VOIuOifUK3uOCiZRhKsEWQaSqlwiDumuPpwF8MRRGsNWFNCt9t3++pdU/GuYG4eolLk7IS2dF1NhA
	8BDFtLcJZ6Ge3gwOm8l/QMgyEG9dpKvEBZczme/RkaYauOOrbamB+zV9q82Y0Yc5pQTc=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xiahD-007UFC-Pm; Tue, 29 Dec 2026 18:09:11 +0100
Date: Tue, 29 Dec 2026 18:09:11 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: YAMAUCHI Hiroya <hiroya@hotmail.co.jp>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"jiri@resnulli.us" <jiri@resnulli.us>,
	"ivecera@redhat.com" <ivecera@redhat.com>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>,
	"willemb@google.com" <willemb@google.com>,
	"horms@kernel.org" <horms@kernel.org>,
	"razor@blackwall.org" <razor@blackwall.org>,
	"idosch@nvidia.com" <idosch@nvidia.com>,
	"olteanv@gmail.com" <olteanv@gmail.com>,
	"dsahern@kernel.org" <dsahern@kernel.org>,
	"shuah@kernel.org" <shuah@kernel.org>,
	"bridge@lists.linux.dev" <bridge@lists.linux.dev>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [RFC net-next 0/3] net: bridge: propagate port FDB flushes to DSA
Message-ID: <8de22951-0430-42c2-a019-bb07a6498d5a@lunn.ch>
References: <TYRPR01MB12901B5719343C7DDF3A78AFD9223A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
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
In-Reply-To: <TYRPR01MB12901B5719343C7DDF3A78AFD9223A@TYRPR01MB12901.jpnprd01.prod.outlook.com>

On Sun, Dec 27, 2026 at 12:27:18PM +0000, YAMAUCHI Hiroya wrote:
> Hi,
> 
> When RSTP reports a topology change, the old port can remain in
> forwarding state. If a station moves to a different port and stays
> silent, ustpd can successfully flush the old bridge port while the
> switch keeps forwarding frames for that station only to the old port.
> 
> This series passes explicit port flushes from brport/flush and
> IFLA_BRPORT_FLUSH to switchdev. DSA calls the driver's existing
> port_fast_age() on each port offloading the bridge port. The bridge
> still cleans up its software FDB. No UAPI changes are needed.

I don't know RSTP too well. If there has been a topology change,
shouldn't there be a call to port_fast_age() anyway? Or does it
operate differently to STP?

	Andrew
