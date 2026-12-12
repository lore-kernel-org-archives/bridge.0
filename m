Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037268;
	b=dL0SiVM2npnMMijWX9TtYhxHxlvmNVSES9B/x78zwKk4W1H1h1bWYmNfFSKfUwXMzYHq
	 48lwCPkK/KQ9TNYbiw7o9hc8EysOvTesTVIm8GP2tQW477kmDkFvD6FYgCAa3lBjEGZ99
	 Iip+nmJevV3pkZbEZZrpHzgrl8+usM9EyjJQDax3XPJMKPlYBOeYCkuY6kkbgG4Lh+9mx
	 tdNnwfadiIdWk2ykdCdtabdSMiYKoTPtzKYSKZLt4IDHWBqrWnanHTbxq3amEtBkvdEa2
	 tMPI5+S3J7jjXtQ5E8kbO2YPJEpVJS24d4Qo/F/wjvxsefQTyST/vpsXtRV3eW+9wKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yD35bGpmCCgu/HLogIKGUw3I4XE9qUTJUY2+/2+nDCY=;
	b=ft7NrHYNNQHTT0LxREN9+dC3oqLEsslOBS+HffBigo7jplpIe4o0g8HBKW5gpyZS3viR
	 L8O/6gCDUUsE6QcHqGAOaMCrPq24Nj78FiC1cjtYMsiffw/q5nVJQcCL1L8t2yUsEw79f
	 3FZLqlcpTnW62c7a5hZI6U0IsTx1IifSuCM98B51biqbEqBVGdKoqH7fHIoyQpKR2ZqlZ
	 4Wf1rJwyVbpQT2E/aVMQE647EYNzRdKx9Vdq29/4+XvpOBfDv3APRrosQ/JdDbulSFo0i
	 At4S9/CBfxzwB9658GBcayDrPsatGDDW3grGsuQsjOeEUSkmXR0WTkpLNFeSExhpg1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZjus4eb;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C14F606A31A
	for <bridge@lists.linux.dev>; Sat, 12 Dec 2026 01:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C14F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZjus4eb
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386c336eab8so1214196eec.0
        for <bridge@lists.linux.dev>; Fri, 11 Dec 2026 17:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037267; x=1797642067; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yD35bGpmCCgu/HLogIKGUw3I4XE9qUTJUY2+/2+nDCY=;
        b=lZjus4ebGw77oHUcslm6CcItakDuDjx5gVH7GGkHhnMcWH9ODWHLZYFoWRSi3yDLTJ
         tOo+nqiSd8G6dd3r6TcBLmP0/dNPAXtM7YGxcFmSdqPJR46+2cky2wjXGXCYAX7MVPSf
         f+5ly6vvetcKGr/Y7x/eS/63/rKeXo66F/Hy4F5Q8VXnJZ329McGnSSPB/u0H6qCgNQv
         hP3N5B7qtEPpzl75leaPzQbEybDLIT2Y/NwauVJlj0LCwARRtLNoRakzzJCqFGlAwh3d
         Vbcycc3nuUCBlhuthGiAJs0dNZ3KYyAWUkLFobzhCbhHxRPN7u3ZMbfSuUy2rP9Q2Z8i
         oIlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037267; x=1797642067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yD35bGpmCCgu/HLogIKGUw3I4XE9qUTJUY2+/2+nDCY=;
        b=lZx2a+/AbvPFZuxpO7+IhXMCTkas3t9Hie52w3a6B7a9L0tPNs+GLaBUMzCNByWoeH
         lAzjk3dYagACmN5mhlyUj4KVZ0RwQKYPr22V6HI1bBltt4jAogDX5uYfaVVOlZc7anG+
         WCFWmeB3gEd1/6XYTO+emSHg0+4wKiw90/gGGpgH9/c8aKV0ahQnnU40a8WQWUEMDrHe
         R+W1mPmQV8wbRJepOd0WBwk1F3AqZIAFeaM1bl1NJE0ADT5y8pIp2qf4FqtrFIqCYFBX
         m2eToCBmLK4EI8JFvaqVmCY7rCwIgo+HEB6tE97ph8UlLM7BPpc2vCBYKo1QyWUmch6s
         43Bw==
X-Forwarded-Encrypted: i=1; AL+hErEWgO+5I2WIDZ3wFyyToGNwA0Jxp1BmtgQyM4izXUBu1u9OLr5s4xdTGwr2rNWsOK2V3F7hkLc=@lists.linux.dev
X-Gm-Message-State: APuU4Z/KzoT5QnhIaxsk+dJWSQmd9sTlOEhZKDAVb+Q0mUIK+rbS2kDH
	LfNQuCe5XVSYb43Q5eKqufHVIl4qkaOeAKlcFb0W81XCRLMZojCFbTaE
X-Gm-Gg: AZFdTZfKu1LVCtyEwPNvWkp2hoc/h2w2oSvRHi7Jgi/ylHvIBpiX2GJfYYX0GYWbi/n
	hsLvikychKGLWJo7leakgGurX0/v1FuZ+0WhRDj8GF0RfEHIomUQqmg9juR9wHw8Gcqyt/8POAy
	+Iw5wzzE0epxwK98jBs7rIH2XKr9OOquSXzp5aDF8J3E5ssj0UFxBkrfsoZDHWhRAJP04IFNv8C
	KIoaDahFMbRrKTx4qQgnZW8FcfR/FbR2GAHFHah933wI9FoEuynKRaay0WlpUf5pdCjA+4AxK7X
	jPwntcKod7cUz8r7bwk/Wf8XfGJYjW9+XXzO2yIwTx+wgtDvG2xJLgzU2Kt33z4HCC/+rQ/HDcg
	p72G0VpGlJPZCYNEB7R4vZn1UxUxBY4jdVqfoZlkEdGaJOAwjrpsxu9/jGklt8a9uxv2Ro3Sh+k
	6z8sQxjwXwaJqnYTBm0Rs9d96xi8cGcyJDyoDFQun0lu0dNM9dh7hyxw3biwCo4mj44vpai6tOm
	B2To2hgCGivuYu1TeJUSWk5EQARC+Jx97WHLcRgW6TKHhig0Sqop2INzPaSYNBAnueoKBo5z6Nb
	EZ52azjK73IThajOpYmjMRnNorAPk8v3SnBPYtVRczU00xUFg0uGGWND2i6QZVRDT96aqvJbLDA
	9WBnno41u9dGOyzv5BmPLikU=
X-Received: by 2002:a05:7300:f40c:b0:386:ab85:a011 with SMTP id 5a478bee46e88-389f49738cbmr470917eec.27.1797037267014;
        Fri, 11 Dec 2026 17:01:07 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm1130183eec.3.2026.12.11.17.01.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:06 -0800 (PST)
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
Subject: Re: [PATCH net v4 1/4] rocker: fail the bridge join when the offload fails
Date: Fri, 11 Dec 2026 17:01:04 -0800
Message-ID: <20261212010104.3569496-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179695299353.3148.10132850497569049083@kernel.org>
References: <20261210010815.1596371-1-koralilgun@gmail.com> <20261210010815.1596371-2-koralilgun@gmail.com> <179695299353.3148.10132850497569049083@kernel.org>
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

On Fri, Dec 11, 2026 at 01:36:33AM +0000, netdev-bot+sashiko@kernel.org wrote:
> On this error path the port gives back the internal VLAN of the
> bridge and then asks ofdpa_port_internal_vlan_id_get() for one for
> dev->ifindex.

[...]

> Would it work to save the old internal_vlan_id and keep the reference
> on the dev->ifindex entry until the join has succeeded? The rollback
> could then restore the saved ID without any allocation.

The undo does the same put and get as ofdpa_port_bridge_leave(). So
after each leave that succeeds, the port can also come back with
another internal VLAN ID, or with ID 0 when the allocation fails, and
the join itself takes ID 0 on that failure too. Whatever a new ID does
to the routes, it does after each leave already. A fix belongs in the
ID handling of the join and the leave together, so v5 keeps the undo as
it is and states the limit in the changelog.

> That handler does more than set the ageing time of the port, which is
> all the changelog says it does:

Right, the sentence was wrong. A join and a leave that succeed leave the
same ofdpa->ageing_time, because the leave restores neither ageing
time, so v5 keeps the handler and fixes the changelog.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.
