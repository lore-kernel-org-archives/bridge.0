Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690351;
	b=MlxqGTrcjg0RkJZBrdxXa7ODY2uEfp4cN8ElYZctsEpbJ2uQkB/lcOwqmO7fJStpUGHP
	 o+AxBI1jGofIiJ12jfqC9tFAZJ6Y8OIOA632iMtoo4bBuvRIs1e8p6uCeWiS460uAj9sq
	 okkPF9cC9pu8zgNTXRk82TYJgZfRJVcx06BNiGDps1tRyB8iym8boGByr/eP+7y62Ih+6
	 dwI2Zqw/lL7NEht0nfVJ2xeWDzu/i23OhwekoxAvGDiX2bvmBuNO1fRw9QyG8dwbEAFLf
	 URcvrAL6i7Kywcs2m6HZh0J7jXvz9IFlw+Zv+SVwvdCl+VMZ+zUT6sG83H0LKY3dkXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SSJIUPWbmRE/UUEblRlG2sDuxZsqZSqwzs9HgrM1FDg=;
	b=D3T1FCkxiRKYQ+R/LTSSZUQYOn1qk+nxdecU3+/QWMAuPqEmjJoxCIYsO3L2h+4PuL7F
	 5pA+s5Y9XZ46buKHt3eV1hvGlEo0H2xYn2kgA+NC/i2Sv8DUsQm2hviInYsANs1TENXB5
	 2yxuW++KFmFiE20My50rDc7szvq5oJauJWrWqhoHFr4U/oOpv3b5RPZ9T1SxoXZewbvEL
	 KbxxPwjBjLAY/F6D9zeJ82hz0E3sa7sefv12GUHIMimq7XQbAcTMciw3TcGzH29M8nR/v
	 LfUgHDucq3HFJqUhQwigXSkWSbkuY9pC4LqnTq/29IBxbUNMcooFFqWC0+boCOFLZvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bf26phSI;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2934606A683
	for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 04:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2934606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bf26phSI
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f717c964faso62522255ad.2
        for <bridge@lists.linux.dev>; Wed, 30 Dec 2026 20:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798690350; x=1799295150; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SSJIUPWbmRE/UUEblRlG2sDuxZsqZSqwzs9HgrM1FDg=;
        b=Bf26phSI1tVTvVCojKZk3raovseYq3T6t5l3iof8hhA3zc3O8T9Rb2eH1l9PVj8UUg
         0IID+0X9Wrm83qPGZD6hmhtDYCEOIzfm55hyA4M4AU4i/CnV/Am7f6twKNYFyY+O0vjD
         b+Ubvd2TNWX3QMgcctrZlNQbUKa+rTwG+wkrBFE4gg179Au40VuEhHdWGiwNLHuPTo/1
         biI7d1pE9tsh8Xthw8ScTiB1B/Pgi1xzl8lk95S2LPNyH4VRD7aZmo3DDFYlUP+O5owL
         iVrz8nu1aaTC80jktkyf+hK9pNoBlq+Dpe7VKsbcVWoMXAXKVIhB8MG/RYg8g1ALBHIF
         ckmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690350; x=1799295150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SSJIUPWbmRE/UUEblRlG2sDuxZsqZSqwzs9HgrM1FDg=;
        b=Nwnf6uO7/H1Sta82oNp6vGIAM4hetIKzWkJlhkqQbKKUGnF4elJkOBxIlG1DCGSRaK
         qwqd+ZXg0qKarzC2GiZzao3WcCTFsTdkULoold8YgXnA74WDGbNf4quWvGeBRm185XPq
         IkI2KKQRhieKZCV1tXqHJZRA8rIkl6N/ygQHJYZp52YTjkwUZYD023bv3+XdLKu090EW
         nKtUCezIp37Q5lSlk6HNiA67JIXxi0s5pfqUNjrNNR6MkGpaaIw3SZDferXXue/FJ1Bh
         WDurIWV/TppN+BQqILLHrYXbhjgFagWshtCdpq3Vxg312Wbl34aval/oYolXrM7qjc5r
         ScoA==
X-Forwarded-Encrypted: i=1; AL+hErGWb19E+Jx0uZcEcP5hOfDhwyC0aKgkUPR59dS0ChjLDYp65i+hZAfktA6SqEChdUfzmDXuLEY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGqYJ9okwEVTLZilho/u1r0WDqtE29/liUkCBomYMmq+jic0tDt
	aDNylGGMCEjOdPtXIS7MZv3Iwe329Me1FAjWiBQ7gycIdjyHIFAvRXxn
X-Gm-Gg: AZFdTZenZLN2VN2Set7edym3WPUSXJ11AoeTvOboP4Jqz1XSxR+w1xsMJoEkxeTS66l
	WitiWC20xTNl2qkK0hThuNyQ6gkphfeKIWoijtpLWWqvBUlITz48oxnpSplsHCTeqiU3RL+7qb4
	CCpi0jkcYjyQfVYktp6HYBX45e7TpBmNGR2m/E6fw+R99csoopAI87KMmzYuKR5qVaGdec9oETY
	/DGpB1mGftJuHpNf/15AhCd0o6QlekYjpS+D/hl9w17oQS153T4jNfnci87l5VE6iaaAC9lFx3x
	dpAdg5sU4gHnmzWOCSOzlGON4kjqsbSYqOwVjoIWWipY0ciqpC7lMU2pvhMFwY/WrPZPgr0uKyo
	xOxs9wxYvyHFP+H1UYRi0NguO7vLn5oh1q66OpXZfz1uWM5GbmXHZ8Rvp1SYD23tRFedIgsWBEH
	XUrc5YNnvyiRTfwqLbEGB8hdbiyEL3W2snBKECb0wbaTIlXxzy15w8Omut3lt8YBCz5R2RKrYX5
	hsR8BJZA+OM48nvbQQbhkdlWI4K6KrruBk2bELT7aOFzga9HFFXZMVkwexe3gSYWFNEUT1qNoP/
	HgWiieY0qP7ET2xAqVKcvTLsIYCUvU+gz+SmiLDHbfGpTbOB+/4+9BamoeUwUPRI
X-Received: by 2002:a17:903:1cb:b0:2f8:95bf:cac7 with SMTP id d9443c01a7336-2f895bfcf73mr9571955ad.50.1798690349919;
        Wed, 30 Dec 2026 20:12:29 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm217437195ad.36.2026.12.30.20.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:12:29 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for Ethernet devices
Date: Thu, 31 Dec 2026 13:12:22 +0900
Message-ID: <20261231041222.1193-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <c23ea81a-e34d-4934-b495-ca90ca5af7ac@lunn.ch>
References: <c23ea81a-e34d-4934-b495-ca90ca5af7ac@lunn.ch>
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

On Thu, Dec 31, 2026 at 01:03:21AM +0100, Andrew Lunn wrote:
> Where did such a packet come from?
> Is such a packet legitimate?

From a device without Ethernet header, for example a tun device or an
ip6gre tunnel. It is legitimate there, an IP packet simply starts with
the IP header. So that device can't drop it. The packet only becomes
wrong when it is moved to an Ethernet device.

> When a tunnel decapsulates the packet, does the decapsulated
> packet have a sensible number of bytes? etc.

For the devices that carry Ethernet frames, yes. I sent frames of 1 to
40 bytes into tap, vxlan, geneve, gretap, ip6gretap and L2TP, and all of
them drop everything that is shorter than an Ethernet header.

nft fwd, nft dup and mirred also put packets into an Ethernet device,
but they don't validate them. bpf_redirect() does it at that point.

> But it makes no sense to mirror an L3 device to an L2 device.

I agree, unless vlan push_eth adds a header first. Then the check can be
simpler than what I wrote: always drop the packet, and don't add an empty
header on ingress. I tried it, as a test only, it is about 30 lines.

It would break [1] and [2] from my last mail. They redirect from tun to
the ingress of eth0 and of lo, and today that works, because IP only
looks at the network header.

Is that OK for you and Jamal, or do these two have to keep working?

> It would make sense to pass a PPPoE
> packet to a qdisc, because it has an ethernet header, and the qdisc
> just processes it as normal.

Yes, that works. When I redirect the Ethernet device below ppp0 to ifb,
the qdisc gets the whole frame, and fq_codel still finds the flows behind
the PPPoE header. sqm-scripts on pppoe-wan redirects ppp0 itself, without
the header. ifb only queues the packet and gives it back, so both are
fine there and ifb doesn't need the check.

Thanks,
Minjun
