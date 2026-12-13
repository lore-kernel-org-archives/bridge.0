Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128136;
	b=kDc8i4HWu/yywm6+YJYUMk7Yo67FD8OnlVywOWls9TdpAiwn1F/MO9i5P9lv5KeNLVv+
	 EoY33hoyLcuPCYKkE6jn6OagOGC/BXJ01o0CgMn7tD/doQp5VIgLTiY8h0klAKnEAPaKp
	 jPIoEYVyRZqa5uRtvfHbBj9s4zbVnsWmsuasdW6JrouX+X3chm0Qc+KRAnlkyBB+qdka+
	 5C96r3fpRZ2IOAOpF/V3h3uGebYxP8LpYG0UG1C2HbddjVFb2Jat/yc9qBSGNfZiCgpOL
	 f1wuDnvA9FmJjGV7N0dyOH8AhYwgrIwHdn/f9pEq8a+UihyV6IcXf7002uavwrSVcdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LAPU1oxipYwgm6GVCflXaypeZJoCT7opyySfMd6+YV4=;
	b=5qEJ9kAQ+hXJUdhN5oFP5o7laskpiLXn60c0GZ2UmkF/vH2XQgaeCtKRiyVgB9dWbE03
	 p0Xeo7bVGdN22+KHpVmow0AARm78UES2uTCdIcsfGaocagfyfmc3xHdNQr3wKBTRAZfLL
	 RBubyTiRTRtWzL1VUwqWAd93PjA6ueDYT6P7xynYk/0zo1C9F/QPi16+YbbpAiLLE/5IZ
	 b5Ccip9r5oaiXH0t1qeUJVwLwRNQeKBqlGUeKiZsuXtxrATbEVOgyrS8SN397XgoLfnuq
	 opypNi0bIVT/fnHC2oK1g8Y5BmnYBNH3lEDRWCIaa5kDdxkzbA1KdyTkPLNXstwynVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehquEV++;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7E3606A31D
	for <bridge@lists.linux.dev>; Sun, 13 Dec 2026 02:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D7E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehquEV++
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso3209174eec.1
        for <bridge@lists.linux.dev>; Sat, 12 Dec 2026 18:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128136; x=1797732936; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAPU1oxipYwgm6GVCflXaypeZJoCT7opyySfMd6+YV4=;
        b=ehquEV++7lK2/V0GUOq0WisUJkMJQxU+Bz31sXT6qR3U/+x+HZ8hFud0KDMjRmRuIR
         Dj+Tc6cUw/poHSdxoUr4YV2ToTgHXxt25BFYtv0kbWEOSUpNeHnjpnOwoTbCuUR2acaY
         BOdXsKV3oQM3T7reM+hrKoNGGkA3LgqHUJ8nsW41B5SqgNPv26g17IEHIPQofmId9qYE
         fu3Rl2dBDPsnR0d0cOWmBqehE4mqmL2DjtGSl/luxJTQza9ufOK7P5lhl7EFVRqQh4qF
         XAhHKafEld3wa2o6QX5AtL5ljD8ihWCJmAOwr0iEwEkf7t1YvNrtoMT1ve6KM2iPOl6v
         lZBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128136; x=1797732936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAPU1oxipYwgm6GVCflXaypeZJoCT7opyySfMd6+YV4=;
        b=zui/W+ENmVn1Oq5YzWNbEyF+MrI2lo23zdefEOSIvwK1uFtVC4Kv2hLgafcsenivc7
         sj+0KZFtMcq52W5dihzuOlCbep4QlEGtwPcQ2Ix+aEjM/esoLupnpRT9Q8Qud876Gay1
         iCSi/883+JAZDHtvkItWQqtrs9VzAjkLxf13imwSMAUx4QEwR8uAQ0IeJWDDCVsJCiF+
         4kfZNjvni5kZ6JCTAUHC6YWC5nox1cStHtD34fDYa9BAAUe+zDyeW3mpjzevrmbypjA1
         CzljK+mRfxosj5lGSQ10VElfaZlkkuPt5Jo58OEXHZleT+v4bVF83Nz71dErkZOxcWjU
         o9ZA==
X-Forwarded-Encrypted: i=1; AL+hErEl6bOB+bLtQbnwzH0bDy1jbNwfeIKJR+sGeFHD8AeAKV86XluKV/Jn4o7ZCDjA0Sf8VL6Ao8U=@lists.linux.dev
X-Gm-Message-State: AB4q+uHFwxQIyi5MuUWWEVDPz3eiKKaB4RHn/IuQoLQb8EB0IBgtIgmF
	PRYWkvIxX7EmKvAJH3A1E6F3904et8tZV/zGODyvpSgJihn1p79qKJtl
X-Gm-Gg: AZFdTZe3+uJot/rK7BSJX0a7eUAnVx6yXwUGGRGX1Aat5wz5lD5UMqm9mJT5Do2UYgk
	0bYiSnYlgZ1ufgnMFteR6pY1BorsSp4SA6p1SPgLZKeKqnXnqkVrvCdHyIa2lj0h10ohZa9OCQL
	3IhP5CT8/0EJ5hn7QeGI8EzZXfS8NZs+s9spxt2fJPovSKgUoJiIE6b/e8AMkl2g4o9d7WLuKU4
	+yzauBBHra3joT8qmboCn3D9ANyRgOGqYh9bIKipEB7Ooim1vGS7CQ07P2HOqRyOADOKqvHAQeU
	+t1V+Ivt7wU7o3uwFTaE6z5DjhMn6NtqM9s/kitrp/gSF3Qs3DfsaVRq/mbyCpGxTmvXM5+QVTM
	Z1MU3adA7q6SIPWJNJpOUO6S2+VlPdQWvucD5R2tiJTFo0DZWfuG7/HdskJSg4VOXDrKo7f4Q5s
	6WRfzRYobHpKwqAyDxqE5yzxyl/V2wjuoUr8UlOe6oak21rzfQNiZujb5Pytb4ZR0Spd2RqXaPf
	fxN/sesoxCcIp+6gqAyav+ujxspeFUQn4/HZ5W90dHLhCKtqKrA1SCxJaC+6+0gjqSSaXrnB55G
	0WpAV6+DBGe+nnORuPyhBDn1j99dQNmWsOlO2HqKvIgPRMtKzfBVpznX44XQ3pYI1zHD4isAjor
	6f11wfnZzTaSuc4xI7Y1aMA==
X-Received: by 2002:a05:7300:7c04:b0:386:a728:6c11 with SMTP id 5a478bee46e88-389fc93a7c5mr2364149eec.17.1797128135494;
        Sat, 12 Dec 2026 18:15:35 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm19430533eec.15.2026.12.12.18.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:15:35 -0800 (PST)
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
Subject: Re: [PATCH net v5 1/4] rocker: fail the bridge join when the offload fails
Date: Sat, 12 Dec 2026 18:15:32 -0800
Message-ID: <20261213021532.989229-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179712404483.3136.3017615111096687924@kernel.org>
References: <20261212010142.3570196-1-koralilgun@gmail.com> <20261212010142.3570196-2-koralilgun@gmail.com> <179712404483.3136.3017615111096687924@kernel.org>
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

On Sun, Dec 13, 2026 at 01:07:24AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Would the same guard as in ofdpa_port_attr_stp_state_set() work in
> ofdpa_port_attr_bridge_ageing_time_set()?

Yes. br_init_port() queues the ageing time with SWITCHDEV_F_DEFER next
to the STP state, so after a join that this patch refuses, it reaches a
port that is not bridged, and the handler sets the ageing time of that
port to the one of the bridge. The effect is smaller than the review
says: ofdpa_fdb_cleanup() expires each entry by the ageing time of its
own port, and the switch value only limits the period of the cleanup
timer, so the other ports keep their ageing. v6 adds the same
ofdpa_port_is_bridged() check to the ageing time handler.

> If the first ofdpa_port_vlan_del() in ofdpa_port_bridge_leave() fails, the
> function returns before it puts the internal VLAN and before it clears
> bridge_dev

Right, and it is older than this series: it needs a failed allocation
or a failed command at the leave. The check in
ofdpa_port_attr_stp_state_set() and the one v6 adds read the same
pointer, so I will send a separate rocker patch that clears bridge_dev
on that path, after this series.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.
