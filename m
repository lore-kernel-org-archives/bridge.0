Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128139;
	b=LpYs3A+VKvGJ1t/gaeE1z4dCE83qH7OK6qUpQFRbXkLVxccbaPznFcHfrjznG9qjcoEq
	 I8STkFO9iMeJdvSz794V15WlRpN5PngI3LcJ2Lcu3D1ozQ8eTo3GEULfFA483Mjut/0AS
	 uot8Kj15vprwW9JUSz8XpPZclUabNmGDqDU7AcCiYqnIKMfErfsmWEghIkxdIRFBtKRdm
	 dbDZryNl6g9+tl8DomzJWxdHM2VHIq4qmrXDW1U2Ux8jcouTqSKg6aCTRM6Qy4NbWQBkD
	 b1WOs5H4nj8djxxyV6QSisk2cE7GUkTaybhXTzqitOY9LYwu+t3WdDb+iTqMfTqKIFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5YIAZZUaJbhndX/XuacjwfYRWuUlMC5gxNGGHodXuUA=;
	b=B7npkCdo9zXuqfYQoMmD0xVwFwloeATtvTsV7bNBLSJqV8ZpMwx6GV6hjbTML1HnGFY9
	 7yaNVHc+dJIh6oMIZpP99GDqJP9jWeco3qydfTHRXmKz6bZk7ksnL+Ic2GbMHFLUaOtg3
	 uWN/JICX7p4gqSFlDbUEOP3y+e2kZC0on7r0CxUnPfTEGPWTsO7+uTB31x/vUqEMzJdZR
	 +uPSJJZvbb2aY25uAZy1upW7TYpwOfxlRAOJbCMAmjt3B0aMmMkhXEHAb4KR8OumaPN3z
	 zfrX33gLgUKln5sfjiZ3zx9ky/F3Ccu7hMSREo9thKPtqa5zqSgIdd5MWF4ZWCxN9iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UApnHKL2;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC964606A31D
	for <bridge@lists.linux.dev>; Sun, 13 Dec 2026 02:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC964606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UApnHKL2
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso3209203eec.1
        for <bridge@lists.linux.dev>; Sat, 12 Dec 2026 18:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128138; x=1797732938; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5YIAZZUaJbhndX/XuacjwfYRWuUlMC5gxNGGHodXuUA=;
        b=UApnHKL2tj4X1k2/lVr2tfzYc8Np3VcjhY0LhnBLSF/Zvu1PsNKUvo7X4VkKMLR70g
         RbqaTiPwxekiZ7EGlY7K5OAuwVCM+yTvU2G7ifXAVLtj/kHsbIXn73kTPnfskaLrDJkl
         A9W/8ouQ5ul4Rm5rDCuS/KPAJIWXG4MVB/9jINmVV9ZuGrvHD5e68d+IZQpEwbhbk7vw
         77UwgQh+a5mnoHBINoqeMkhm6XWQyPla3UlYSSmlPiFfXUVklzMHeQWMPQ+ilaKhk+bS
         PSDMSpsoZziqDoFll1xfgLbelBnCWvhaFRaAsCJJjqutOP+27/NwCEROS4a5ZLj78KlJ
         rCHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128138; x=1797732938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5YIAZZUaJbhndX/XuacjwfYRWuUlMC5gxNGGHodXuUA=;
        b=oN1tGOkyxX1dS6uhyo/a0LQIP2R+vP1nd2/sc+/RLoUdbNV9ERj5fLhoTNJCkJWX0C
         y1Zgzd/B3onwCtHc7j+9hCYfCG56tl9o4NSIeffuBhd75zS0/XA7DPiWFN4HVNWR2f71
         YobdPpzkRFHAP/ahTVL6yvtBMV+q1R7cShc6ExotR5JT8AoqNAKFTuQGytgx0ql4ZOaH
         x0akCY20a+I65J4fs+2vtf0oEwid3mLsvEjBXY4s0ML7Y877u+2jWq93L+G5I0P4v94b
         DYo+F086W5XJo4UrpV1VeDnh5M7rkrKd4z//GZSoPci862aKKlyx04E4fddWg3k+AMBA
         Xvsg==
X-Forwarded-Encrypted: i=1; AL+hErEkob+GdAz1QHGu2WRpeC/v+6RBmizUx9fdhw5l+tXO1nAkL/c8/9n7Wr0ZVZZL8xHI+fNoHh8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFXNmLrUN7zSJD0m/W0wXIaOXemVUVshDveUpWVVw1+8DytlEzl
	ChoRpvybR0CRVkfBNwK3VOjax5QMwfJl672c8ocMBKdnEwGofOXoMz3n
X-Gm-Gg: AZFdTZeQ4pYGgr17MKY7HTkhAFiSIGor4a6bdDjYpXM71cK9lQjxSHn2B0ANWzVC4Rr
	A6f3qcTPDvp39HToZ4kQJPjLCD3SZNPmztdA+S3ZnMPQBsHMXIHudsHGvAIIGb0I2Mbu59911KF
	dYPDK/8IJdv/1ZAmiOzOxAkEavHCfkPMYLpj3ArLHnmiIWyfRXDgfoVcybpU7GqF6njPs6kSEvi
	+tdoyCABDSsWJ2RvC2mR8I2xjZelyV4dJIFCYEiQrs7YBWG1zGpUllcXQMf1+crXeGtvt6yMXUs
	hIgD697skibQYb4fj5NwbaysqanGl7DqDzbtkKfUuDih2AYd/7j0Y409DbeDGqx1qZ5alsljhmr
	wVPuqEzDDMBAqbKngqKzoA4VId+hfDMlzFEdOCg6RcvVzD3brA5SsM045UCcCDfvuJmvcR/dOiE
	UdONLWm/+95DUD1UY4g/rzS5qRREdQPPgVNhX/VQRvUgBDrVgonw88w16QpwO9PBxAcd9W/3bje
	jOegwvOC6eg3q1kEHM6j9e0pSvaa4B2JiLlzHXaWM+YJtlDz4TLKLKXZh2bZo9MApJpis59lFE5
	Ps6hjpnWYIEJtyN0zqsrLGRdorj93Z0iRcfCNRtEqqGMnRe5dhAS8flSIYevb54l8QPw+HQYaIS
	1YQq/pBwL1QJcto2AKUxjea/+Gty2CpOiUZOUfc89R04=
X-Received: by 2002:a05:7300:4352:b0:386:b99:8ff9 with SMTP id 5a478bee46e88-389fc9925cbmr2679995eec.40.1797128137870;
        Sat, 12 Dec 2026 18:15:37 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aaae1sm15341918eec.10.2026.12.12.18.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:15:37 -0800 (PST)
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
Subject: Re: [PATCH net v5 2/4] net: mscc: ocelot: fix the offload count of a bridged LAG
Date: Sat, 12 Dec 2026 18:15:35 -0800
Message-ID: <20261213021535.989291-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179712404664.3136.4680133366098754123@kernel.org>
References: <20261212010142.3570196-1-koralilgun@gmail.com> <20261212010142.3570196-3-koralilgun@gmail.com> <179712404664.3136.4680133366098754123@kernel.org>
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

On Sun, Dec 13, 2026 at 01:07:26AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Should ocelot_netdevice_lag_prechangeupper() call
> ocelot_netdevice_prechangeupper(lower, dev, info) instead, so that the
> bridged LAG's unoffloads match its joins?

Yes. The swapped arguments affect every bridged LAG that leaves a
bridge, not only the nested LAG case that the changelog names. The LAG
bridge port is not unoffloaded at that leave, and its hwdom bit stays
busy when no other port of the switch stays in the bridge.

> Can ocelot_port->bridge still be stale here after a plain sequence of
> commands, so that the unoffloads still don't match the joins?

Yes, your sequence needs no error path. After step 5, with patch 4, the
LAG has no hwdom while swp0 still forwards; step 6 hits the WARN_ON()
with or without patch 4. The err_join path that leaves the pointer set
is right too. So the check in this patch does not make the unoffloads
match the joins.

> Is this test inverted? ocelot_bridge_num_find() returns the bridge_num of a
> port still on the bridge, or -1 if there is none.

Yes, since 54c319846086 ("net: mscc: ocelot: enforce FDB isolation when
VLAN-unaware"). The clear_bit(-1) case also needs a member that never
joined to stop passing its bridge_num of -1.

The forwarding hole for a LAG that already has several members when it
joins is right as well; it comes from the same end of the loop.

v6 drops this patch from the series. The ocelot LAG fixes go to net
first as their own series, and v6 of this series follows after net
applies it, because patch 4 adds the refused frames after step 5.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.

pw-bot: cr
