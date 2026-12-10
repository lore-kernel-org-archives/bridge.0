Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864880;
	b=tjiHCDqeCoqAKupE8YZaY0fThe8o6lD3W9AHxrMPyi03WaKsA8D0enUh9U+Tmi8gKRvO
	 SCMjQUNKFm3tZMb7cd4Gxjv+b83QPrjUItbfekQ7JGhARbZQ89LlvbMZkHzJohUJNjHHT
	 A5DXEUXR3y0Jb+EA92T8hOOAlLGUjyhEi8OK1/JDlbpLzytVesb9Gz+km75wVyQWPXkWW
	 ubUdH6ziWZSEMEDs8EYOOj8Cg22w0EgCK8n0ZU7FTeW4AA1m4qDfYc0yNQIFeisJNznDP
	 ePayv35kr+I48D1yxPFZ9+UyM9ZeoOfgPFpRAVuHZYdkEf+EKBzpniy7rlJC5VuQWQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HTKLb0sYLVMpI8fjMwNp8wytlUTr55tgqtd/p+07slQ=;
	b=nWT7nM1sIZtWLtPhKbC+dh65qRVA+JImCREUhFleqKJb1qHeJivLjKRInDp/rYPEUPqV
	 5oB7PPwnBIknBIphDiVdpvEMnmax2+ZcsJm9SNwN0tpvHEy8e61qR/Lrtp6p6TnVijn9s
	 ih33AKjr+grMr58F2izdz1Rf9z+9h/vwUS8I9pHTuvB2DjRktd6+E8LaMUHAC3ST40Rb/
	 LV+/A8qMvqAE91Zu6M1kuSRD6VrrgIC6DslOvSUFFtDGCOXrPRPWWiCE3E4ZovBD+wW5d
	 hp6mU7fI+4rXuZT212eeXQN14Nq+CnnVaEflprKfJ1xG6jOor8WyaCIV6Lb1jCctmlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uv8cUuSh;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C532606A323
	for <bridge@lists.linux.dev>; Thu, 10 Dec 2026 01:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C532606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uv8cUuSh
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389abda70cbso2101173eec.0
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 17:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864879; x=1797469679; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HTKLb0sYLVMpI8fjMwNp8wytlUTr55tgqtd/p+07slQ=;
        b=Uv8cUuSh+zWgfNoje0B+C8QxMyuh4FwU1Tyi5v7jNOSOW0pHC9XKd+SYghZn86HDB8
         sZItRp9+mp1xa5EkbotfAlYNMV7d3Zk1RF+mMWtq6oIvb+lzrRcXJ/ylAlwBXCRYiHPe
         Mi84FMboTx3XtbnTcpfVNCFcQccWeAXJfOpyw2nD9aI8CT7u9iA+6zQHw2Wq4/68UMf+
         2LYoSW8M/sVO9YLVAHeLPgNWzfpzUUOHoRhOCm1qHtqztc+7OfSWiGxdUaH4atDQMgPs
         b8fPKVODA7JUqahovDGZ3GXVCyffV0Td7LHhuD4iQ/1iKmUM+xTMU2NJhLjSmIZQ6fdm
         HvTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864879; x=1797469679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HTKLb0sYLVMpI8fjMwNp8wytlUTr55tgqtd/p+07slQ=;
        b=cGet+czvc8JLiRZPg3sSObK3nMPHBmlgYxRbCmgb2slHVKmU7pFb4QA9APtC7XivAB
         mFmV92tBBXHOOMR6af/aoL40slIBO3Ijg/FgUG3ZdifhOSpKpmvm0rXZtfEDe/RyqhMe
         V55w4apifr7QN1nDVxC4X0y7rpmqlqUgkOiJmr+VhBRwsxIAUJ5Lcgy3rN41Wpc37Bcd
         6efzHz2pHnXe+HJJpqXiahh+L+/D4XsLGJTWeyhgMS8/UcQUieb5s7Ltj3UUSTb33nV3
         wFGNN1ZNEbcvIYw66hLMuOXHaLqeXl8DmnNW09r0zrTKRrDzhEZ56k0TdxczUcJ5WHc7
         OBjg==
X-Forwarded-Encrypted: i=1; AL+hErEOumZqsAQrFIY5wlidVair7wDRJ1jzBcJrs2Fly1dFn6EhyaKj/hdmtURmO0DESLWcjTDs998=@lists.linux.dev
X-Gm-Message-State: AB4q+uHUw7ltuLWqk4DBucX1xiTPsrq0lQqUJ1eUAbaPmxKTjZm2dDQR
	ogd+ETe20r98cCkNPtofr8vG8smRANhCY3tE0iTWXXqaONIeolnWhawu
X-Gm-Gg: AZFdTZeap+gNB2SmHvF61FDe6wiYpnTuwJ6lnadQgatJetFDayy1nJOXRjxFozuWQ5a
	NQPh6mSt3xy+hIC6s1l0HFIsdYvR3YqGeiRAbMyDaBBUCM1r25muZoG/PDik+Y+cU1nepk1+bXk
	z+8rKYVCj5RWSs413+wgd75WDJUWrO9Wjxd6VhjsBDgBiEfhsftLeM/LFzpc/yOlk1n/mDj3HZE
	1CuBmnbWXFCwDyEMITkxdZfFC6oajbILXojOFfEXuyG4cHCNrLnWcCYEdpseaY7EU6FML7S0H+k
	s6hUIDLcN+0mXArp8ngaoALw+8lESbT1KeemIFOoCpzvJDtqNsgGSs87MRzA+jpS0LFSjQHWsZb
	kweUQRQNgj2PKd/j3uT6X7iaP2XDCDYrgwnmQA9fy4T9xc7R7cVwBvy9DqMia8yBZ4UPrPEKJXn
	sZ5AwHKr3r+DLL5NR1PdzPYB32SJNIOdEoOxHjW1CNtyz7mYyVudwhitVWahzcC+KgzKk+iAYXz
	I+Dj9nvvgkDsXsZRwqH7ZGsD+KlRybmmbFiLULJ7QWUGGbqn/2fBqBtRMxz60LFxQCfbm31MM1P
	xkwAR9McODEDA6JTWi1Bwf3PmN5x4hhUPx6XxuLkc8uLqJXRDDbAX5QkEWeh2Ac1nJo5qCFSKKa
	X
X-Received: by 2002:a05:7300:e9cb:10b0:387:43db:4d9 with SMTP id 5a478bee46e88-389bc5d2e1amr4334086eec.16.1796864879505;
        Wed, 09 Dec 2026 17:07:59 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24cbcsm13827350eec.5.2026.12.09.17.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:07:59 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: koralilgun@gmail.com
Cc: jiri@resnulli.us,
	razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vladimir.oltean@nxp.com,
	ioana.ciornei@nxp.com,
	andrew+netdev@lunn.ch,
	daniel.machon@microchip.com,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v3 3/3] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Wed,  9 Dec 2026 17:07:57 -0800
Message-ID: <20261210010757.1596077-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179678566708.3148.10457000931529697207@kernel.org>
References: <20261205024943.3657727-1-koralilgun@gmail.com> <20261205024943.3657727-4-koralilgun@gmail.com> <179678566708.3148.10457000931529697207@kernel.org>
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

On Wed, Dec 09, 2026 at 03:07:47AM +0000, netdev-bot+sashiko@kernel.org wrote:
> The change is in the bridge core. Does it also reach other switchdev
> drivers that unoffload a LAG which stays a bridge port?

Yes. v4 names ocelot_netdevice_pre_lag_leave() and
dpaa2_switch_port_prechangeupper(), which unoffload a LAG that stays a
bridge port, and says that ocelot has the same LAG leave window until
ocelot_netdevice_lag_leave().

> lan966x does something similar on LAG leave in
> lan966x_port_prechangeupper(), while the LAG stays a bridge port:
> 	switchdev_bridge_port_unoffload(brport_dev, port, NULL, NULL);

Here brport_dev is the port itself, because the port event calls
lan966x_port_prechangeupper(dev, dev, ptr). The port is not a bridge
port while it is in the LAG, so the bridge ignores the call, and the
unoffload never reaches the LAG. That is a separate lan966x fault, so
v4 does not name lan966x here.

> Clearing the hwdom here happens while the switch is still forwarding in
> hardware. Can that drop frames toward software-only bridge ports?

Yes, for one RTNL operation, and the changelog describes that window in
both directions. v4 keeps the code.

> Would it work to treat src_hwdom == 0 as "not forwarded by hardware" in
> nbp_switchdev_allowed_egress()? Another option is to ignore
> offload_fwd_mark for an ingress port that has no hwdom.

Both are the same test. It would stop the refusals in the window, but
not the duplicates, and it would make duplicates on adin1110, icssm,
qtnfmac and icssg, which mark frames from ports that have no hwdom. v4
says that in the changelog. The stale hwdom does keep the filter right
for the RTNL operation of the leave, but after it the stale hwdom is the
fault that this patch fixes.

> Is that reachable for a bonding LAG leave? __bond_release_one()
> unregisters the rx_handler before the unlink:

No, you are right: no frame from the trunk reaches the bridge through
the bond in the window. v4 fixes that sentence.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.
