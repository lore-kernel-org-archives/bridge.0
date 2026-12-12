Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037271;
	b=oDoc+H8KTTJ2atxjvBoKVZMUiF1ix7IzhP18wrYng5ghwie5MolZVxlegj1GiokUYBVY
	 4oXkB++b3DpAVCmoEhY+og5f+P6+YCOMe0QEW2WCQAn4DgnHExe2ju7Ofbtbi/YW/uvI0
	 g6Mgq+g1p+o6VQX4MaF/uxWxEs2nxk/MY8of9HUfyZCpO5NllsYID2YflJsINOjpVkuXY
	 fyXQ6HRsqHgXCH5M5aSMs+GJoEKXl2WFn1w/tvwXqAYDrX6OTfED32SxAWmtkZfwdyZOh
	 t0hn5pJ1PjbauSnYxzJR2sFXLSs4wfWvVImg1MREYsTPFY8lWwW5av0qb3QoOP5/W2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0eqyxtM2pYJpSoH2rF+6gkVSLxh8okD9bXeOy3YuoBY=;
	b=4L2f+F6A3WRanSRxp7SyPOrd9Sbqpb8hdHF+knDXsO1txCEPh7dJDxvL+bt6AdBBiY//
	 Bfb0pSWc5HwSy2wfie3rA2077mHZEcN0v389uNBmGwxBMFzfLZ9CSV4qMelTNTMMQ4E8f
	 h/YfjM17y6Z+2nSkHzPL8khaMNeprSUuHV8XhSt/79qeExYRAMvu7k5i6lBkvP5NqTu+C
	 pf0A9gPk7CHwg9tw5UE9a3UA/kpyhB3beBnqj3MANPptv5WKpYmAtG3kE1HOkJe3y3KsD
	 FwoEfaIjRB5UB2YiWsPILh2tcc5sCUmocyc6AMrWDRFXxMb72A2pPLLLtrx43I8BAMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2E0Zc9t;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95140606A31D
	for <bridge@lists.linux.dev>; Sat, 12 Dec 2026 01:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95140606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2E0Zc9t
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-389b2887035so1609964eec.1
        for <bridge@lists.linux.dev>; Fri, 11 Dec 2026 17:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037270; x=1797642070; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0eqyxtM2pYJpSoH2rF+6gkVSLxh8okD9bXeOy3YuoBY=;
        b=r2E0Zc9tlWkF1xpmdADGCplCQDMOKVLnyeOiOy4p/s4RpSP+g40xT40VW1+Bt3uCNq
         FomU0pfPEWskCthytB0UN0uKkog9Q244ltj87l5J9L4fN1oz7SKmD0FQOY2sH2gf/8+8
         C5i2bFjYaGvdJ4IysNFB4enHZYea99pn9FP+596sGvb6yueO69kibRlV/NZ28fL6DA53
         uj7GKJfsLLKUzJHKQKW7W0wdHl7EUdO5oKM03fVDEXBWAUgCtF8uktmJOpp3cOXWjcOb
         718LL7yYqcUnC0q6tGrImtmQaJBw8Id5BCm63bQBTD7rlIwbt5YruzFvfuGNoLMpdv66
         1gIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037270; x=1797642070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0eqyxtM2pYJpSoH2rF+6gkVSLxh8okD9bXeOy3YuoBY=;
        b=sc1jCONpDf85KUUQiJRoUS9HmgvbzqaUGuU7A/2AckxkjjI8t7ogg/RjgInuPIxEwI
         6la7A4YxcnBPEbePb34+90fopqLbHJFFdGGQhOyQ7L4oKn4Y5SPY1jMnxdmNry9lGl1X
         jA6hfRMPcs6UrXAIYYEdDILvdlVA66s6BwvbjrjtZ35xTrNGcCPktYIEiaAClnu4AYbX
         J76fWRrh+hyjoXGQDkFxMKVF7Ick0XuAiv1oBKnfsbJG71pj8fol6bOKGA3jsZUPO0pY
         azPm/bTJ5bdE5/kTIrL9Jjzb5+6DCeFD2HslOATuYFnpwAD7UVbI2puBn/p/EOoLpphD
         JDdg==
X-Forwarded-Encrypted: i=1; AL+hErEIPrSHufPJNr4kNPfkvljIcOtyOxl6FbWgILSWiVZFdjhJr6YrLbK301Qa8faSjJEyBFmPG8Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uEiLUcnsIxyLPFsnzGPOp5y2JEzVqsB02n+/OZS/TEcJAHNn4g8
	MQ2Cr8kpdYkHSSjYXEUeRrEqF7Dg+70l7bBaxVPdJvvHKA9QR4dgYxeJ
X-Gm-Gg: AZFdTZfmjPJzY2VGVj3QurcHwopvqtcSTRX3/8TyRuZMZ2zqeaujnUSVtXx3Swx/+FB
	eYk5vcCbPpbWXgLQI24NNlKjMzNROetId9VsxARKhB3TflZhUQsa3RzqMihLDSeT+3yLmHMvsxn
	qtLmFOOqd8A8Cq4TcQ/mkw6QAVBzNhejGXytlMOP+17moJwUbY+iiPdtzJITC1twMFlcuqqBqNq
	qfrNclhrcEt8G0HzBVJyDcB6ixm3ZwcVLbVAJWT0gG10Ajyt2m42G9i9Ol9USg0Vrg0tFS17EIf
	GHkkjbBtTUG/x14f/56zIE9jFqNxTsT+luHaMn2GnzuAxPbuy4KBOQy6NsK9ShhuNmEtayFHw2J
	M5VvXd1OkRggbd9VYiE43NPU/dZwPgjoXhnczKRZnDae4plLelPJyDhNHY0bbeqjnTLS8N8nesn
	Rzc9iIUUzOB4eb9jPnY1BlOu5cDrOL5myeG6C4MNWJyky5wFNH5s7b9sCERmGb1jOAhqxRjTUM7
	siBY68FoYZqj99uLy2zM0trlWMEm7ZEP/3yv4MKcdajGHV2fT2Q5IIC5wmtrEBR1IPyabA9nB0q
	dCoftsS7l0GqcNYeBeyv95oj7f9UbLg4G4RInGK8XmXTew+ugMs4fcf8IryDzRs02yeUQpQ8yrr
	7Tt4mNTe0kKnj/9JuMCMajgoo0Z2Nj3y/ltA4ebez67eO
X-Received: by 2002:a05:7300:4312:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-389e34ca652mr4065958eec.3.1797037269510;
        Fri, 11 Dec 2026 17:01:09 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm917732eec.11.2026.12.11.17.01.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:09 -0800 (PST)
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
Subject: Re: [PATCH net v4 2/4] net: mscc: ocelot: fix the error check of the bridged LAG join
Date: Fri, 11 Dec 2026 17:01:07 -0800
Message-ID: <20261212010107.3569639-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179695299519.3148.12469764889460580676@kernel.org>
References: <20261210010815.1596371-1-koralilgun@gmail.com> <20261210010815.1596371-3-koralilgun@gmail.com> <179695299519.3148.12469764889460580676@kernel.org>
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

On Fri, Dec 11, 2026 at 01:36:35AM +0000, netdev-bot+sashiko@kernel.org wrote:
> The loop now goes past the first lower. Can it read a lower that is not
> an ocelot port through the wrong private type?

Yes, and on net/main the loop already does that for the first lower. v5
keeps the end of the loop after the first port, so this patch reaches no
later lower, and the ocelot series that goes after this one skips the
lowers that are not ocelot ports. Your software LAG case is right too,
and v5 fixes it: ocelot_netdevice_pre_lag_leave() now unoffloads the LAG
only for a port that joined the bridge, which a port of a software LAG
never does.

> Before this patch the loop always returned after the first lower, so a
> later member never got to fail here. Now later members run
> ocelot_netdevice_bridge_join(). If member k >= 2 fails, what undoes the
> members that already joined?

Nothing, you are right. v5 drops the walk over all ports from this
patch, so only the first port joins, as on net/main, and the patch
passes its error on. The walk comes back in the ocelot series, with an
undo of the joined ports.

> Since an unlink can't be vetoed, should the unlink direction keep walking
> all members and only report the error at the end?

Yes. With v5 only the first port leaves, as on net/main. The ocelot
series walks all ports on the unlink and returns the first error at the
end.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.

pw-bot: cr
