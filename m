Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438793;
	b=l3KZ7wl2ycyCX2E4wSwEBW4SRN+tNWXYpG+gTmJOsh+XKuUK1ns+tEUndF+yW8KgfrlP
	 kGZemsXEbgmZ6l+ueybNd+PQ8D8Vek7XofY/Aodj1U1YVO1fAbpWSMCtqHmTWDHWEw5U+
	 nHpJaXaEPpG5Suoyf9WDp+ghDIjqf1Eji6rO7yhinzjwhQXe4379oceuROY9QvOtEbaFI
	 eIedYG9TxBO/etvhnaUdqDslvYEdfRJlVmgIpfHh88s6NPYSTz/P6Ih6BH82VMxMjQsnd
	 TKOPNAlJm6PLdaxL/y7LQiqmJi9oD/eIEuX64hqL+S98mIEn1TgBdnJyUE/3ACgtYBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jWnCV2IJnKhN6tFX6B1//53M70GRXixed0PZ9/TwAe0=;
	b=j6+UJ3xeFxnZMeJWcSBnjUWF8DrCIuH1r8sml+6zXRStfZAYbNj9hypANepTaQSJc9Yu
	 i7YYUOKyxiwCooY/1t/xIqyJctunrOXTv7l1q33srcc9U23vj4xL2cCibNzGHLxk987+S
	 qlyNjDOE+RaKOECamKjC9ZuXpu20YiJcF8ffPaKSywfM+9zTDcq4ny8fRBtfIx09VLC4K
	 sMJN0D6ROQ2ew5p2ZikHJ9ZtO70NsQ70UmRoHO0+4vcny+GtzBtTEB1r0vfEnRh2wy266
	 /4DILdK2TjRSDEQMhqCrE3Kx2A5fUFYI+yFnjMyRsjZzBTBqvekziH6bWvYEsuC2TOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEMmkQ8o;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8888606A322
	for <bridge@lists.linux.dev>; Sat,  5 Dec 2026 02:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8888606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEMmkQ8o
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso2488930eec.0
        for <bridge@lists.linux.dev>; Fri, 04 Dec 2026 18:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438792; x=1797043592; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jWnCV2IJnKhN6tFX6B1//53M70GRXixed0PZ9/TwAe0=;
        b=BEMmkQ8o49fMJ/5lZVkohgrc5ia2OCUNsklPKOJ+SaOzxEhOVM2+27fU19ysSB1gSd
         78Xb7F/p/V3upl23Ax29m7w7mG58F8zu+hNI4y/r17o0le4Npv61KlWYvpWrWwDjYOMT
         k2g4oF+3Bce7AKyttLTUe1mFkxCLP+WyUIGASqkN4qTMTutfDN5LMWspp6VdMhjJp1XW
         qJqg2do9AFSPYhglY+eUFheH7MMpnKcT9s0xo3aYxQh2vCrgKlt61aKWCaotNdBf5H4a
         4LQS+ZCdhCuqmNlrzJTnANKjyoKT0G+1aJLZnKLnsXasUgUBgW9conzvm7lvYpmkDPN3
         HZiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438792; x=1797043592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jWnCV2IJnKhN6tFX6B1//53M70GRXixed0PZ9/TwAe0=;
        b=dIPlvuJ2igqXSL1KLF67Lalcau3Wwq4tZgeKcTug1PWVtLqK9D6wVEODzJ3iN61T54
         qwnkUSWfE2bEjpzaaNduT4ETtr4CIQmaZt6CtizSMr9PGgBlERDg4THInLIoQNFIl6QV
         80PbLiII3Vdo8ldEYABUAbQroqPoeXpHm6qZ/0esIo2GLAKWW3IDFIZodUbUVUCQG7OJ
         qVzOA+Y9pz2lYc6YOrobSv6twFVs5RWcgFsXMG/Kh5TIvgTFQlv/UTdJtcbKxGa9wma+
         u25YskSRs9C5cvsQRGvaqDWU1xsLQW2fTO6uKNb2A2zulJ45fTUH5xAfB4PkYImns5EB
         C8zA==
X-Forwarded-Encrypted: i=1; AL+hErFVilQUGOrzv+6juf42VqHtVMH6yGXsGAy+JJV9yUhN1ViD8BQgt47mxtQNuNSILfwQDx00S34=@lists.linux.dev
X-Gm-Message-State: AB4q+uH6h/Nbwx4pD8+E0oQAnv5mYeN0gkg6H6DTABzeoVWiRDFxgsAf
	fZoxZEh+QIs8q90q7TW5NmDqjVODTr/lTdzfKxCGAFHZT0bkk/Elblng
X-Gm-Gg: AZFdTZdDWYh2lCqcyp9rs1RPy97iNuYln196Faw9VxCrLpGJ3RoKlwpG9KaQJTkDbCW
	dvPp+17oo9FE8GzLxBhXCEp+0Kz1Pi7OTu6DlZQPuqw4EdCvid4Z8rH1f8V2xdoodwqLq7v6Win
	5AXR2J522cVqgMr6zT56nZsZIejXtiaeDVLj69Er3imhrLb6rK9BZInm43yMecTBGHoNQq1t8ch
	/HIbP5s01RYAlSpOlaIzwbX39/fUYrMZR2lWhCqk8KbctBHN7dS4PLSO0Y4bu/D4/S/w1W/coge
	VxGwcLISOYgdRfsxCBPTQ0I61qMSTJOoVy6QGZ45NcWHXKKx8A5eSZ5OtIpiJtaLsGSVoJQq+Pd
	rMookO36pTESARhcACN+Ybz/1q2+NyYvIoMPXEtgT8bXAIY2RJ4nAPWL89aGOXtbyIBhV0uOZJz
	DaB5OHoInS5DJEAGflJSe/z5yAMbSbZK0GwZFSQtNPxnq5dMbXHZQkuVajGmNyOXcRqEv0lT5ab
	FwZ3TQRn9+w2fD54xytlLV+Fm9HFBIXWM3BDZXVpwGPjDEV9JB1unC0CHEnx5nRyusMNSIiy0LD
	JZeZW06AfUCxBUBvLj9Jbcs14be699GD2e8SwqsgVaHaAfY1WY+vTHvjY+2yR9QqoEhD42V/I/Y
	t
X-Received: by 2002:a05:7300:1899:b0:372:14fb:2573 with SMTP id 5a478bee46e88-387521946bfmr4946833eec.20.1796438792003;
        Fri, 04 Dec 2026 18:46:32 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm17757010eec.10.2026.12.04.18.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:46:31 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: koralilgun@gmail.com
Cc: razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vladimir.oltean@nxp.com,
	ioana.ciornei@nxp.com,
	andrew@lunn.ch,
	jiri@resnulli.us,
	daniel.machon@microchip.com,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2 2/2] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Fri,  4 Dec 2026 18:46:27 -0800
Message-ID: <20261205024627.3650670-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179634406290.3146.7449604759040986420@kernel.org>
References: <20261203002451.517879-1-koralilgun@gmail.com> <20261203002451.517879-3-koralilgun@gmail.com> <179634406290.3146.7449604759040986420@kernel.org>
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

On Fri, Dec 04, 2026 at 12:27:42AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Could the drops toward software-only ports be avoided by not counting
> src_hwdom 0 as a match in nbp_switchdev_allowed_egress()? For example, the
> check could require cb->src_hwdom != 0 before it refuses the port.

That would break four drivers. They set offload_fwd_mark on frames
from ports that never get a hwdom. adin1110, icssm and qtnfmac do not call
switchdev_bridge_port_offload(), and icssg passes the bridge device as
brport_dev, so the bridge ignores its call. For these drivers, the
match of src_hwdom 0 with hwdom 0 is what stops the software copy of a
frame that the hardware already forwarded. Without it, the bridge
sends a duplicate.

The LAG leave window lasts one RTNL operation, and the changelog
describes it. v3 keeps the check as it is.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.
