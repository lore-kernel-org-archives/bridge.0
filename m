Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781775;
	b=ePB+OAxN31QAx/TLfHrzi8ajnIfQQ1DcDZW2DGkPusvz3TZndYw1S+QxTUA7uDVXx1j6
	 O5zK9yh5OgwtEmR/aBkvxwstfhEIiacxxhtlTL8dinDQu4hmVf7pNDLsGzhw9NIX4pkLb
	 ho6t2xoJBtwQqYwa1DyXttJKBN69X0i1bV4ufYpmdfcgkk5T0u9JoZQYMK1Vu/lozCf2p
	 iPMAuJ4PiW2ZOQTZgmCjqcpit61kddE6clmm56/AytmDzEeD6umPV5zDFFojcYz8IkoB+
	 WS4UtU0L1frXhE6E98Zm8xKHB4hSkONDnq2lXmMNk9urOj4btyGw9YvaWQphgFZ468Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781775;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=b0pgahgf6v9EVx3Hy3oP6wH4yE85d+IftTJnsfkVfiY=;
	b=b/IeiBU14gkXr3PdEAfoSMl+irNyok8UkR30bU1xQs/NCi80vdXheeo4fVPNHGioMjxV
	 DNj7CrbjozjvEd9VgPunFRUBW0miz1yUHLCRrrFqAoTG61q0MnPIJ0hQk6CTTdMyACvty
	 VlSxQaYDq1n944V2HcojfJvNeHbL1lvP5J1ek78J3udY5QLmmIaSgmBeMvRl+XZD911lI
	 NNDfzUKmmarvPI2hMoQ1srRHFGMAyDN0jcAtQKu9iOzDZedKfkL1hrIcZ8KtxZbdgJiFb
	 yhgNM3j/mP1ivFCeSBYvyUu8sb/z0Jvt+IhOkEwtPsxaDk4t7cfJE3sTSqGN28QmaLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuZy5LWO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B84606A31A;
	Sun, 20 Dec 2026 15:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuZy5LWO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C4BD1F000D9;
	Sun, 20 Dec 2026 15:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781774;
	bh=b0pgahgf6v9EVx3Hy3oP6wH4yE85d+IftTJnsfkVfiY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LuZy5LWOOul3+j8f+Dc7gW26swKuUD57eURZqHWsm4W0zwwSX6Y81ZBLEk865uh1C
	 pKzq8WmFkdP1T7V9fJVkTMFehar/zwyqE+B3B4vk1dZ7ecAKMNLbxT0ndDbqpyBk1J
	 IlhyvKLokOoujI6o4RVeqM20JFzY3aVP/PyQfTUwe0VusIVEjHtAUAI+Gt+2kVba6W
	 389FcTVhqb8kZelNAo4MBmI9vtKXBMc0BLsf1dl+xK9WHGaRdUIzyVUULAmnveTiSS
	 21EDQJXNO5FnuogbnxWWFbAi/lzHzQCmcn91bw68WAQl1E/Jfmu3Nkx9gy9URcZrOU
	 hTeaN9ff7TyiA==
Date: Sun, 20 Dec 2026 07:49:33 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 netdev@vger.kernel.org, bridge@lists.linux.dev, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel
 <idosch@nvidia.com>, Alvin =?UTF-8?B?xaBpcHJhZ2E=?=
 <alvin.sipraga@analog.com>, Florian Fainelli <f.fainelli@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>, Tobias Waldekranz
 <tobias@waldekranz.com>, Linus Walleij <linusw@kernel.org>, Pawel Dembicki
 <paweldembicki@gmail.com>
Subject: Re: [PATCH net-next v5 0/4] net: dsa: FDB events and tagging after
 a port left its bridge
Message-ID: <20261220074933.34f7e43b@kernel.org>
In-Reply-To: <20261218091219.1546567-1-julius@bairaktaris.de>
References: <20261218091219.1546567-1-julius@bairaktaris.de>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 10:12:15 +0100 Julius Bairaktaris wrote:
> Patch 1 drops the FDB events still queued when a port has left its
> bridge, and frees the bridge only after its lockless readers are done.
> Patch 2 holds the device that a queued FDB event reports to. Patch 3
> grants TX forwarding offload only for a bridge that has a number, as
> DSA did until the grant moved into .port_bridge_join(). Patch 4 makes
> the taggers forward a marked frame on behalf of the bridge only while
> the port is in a bridge that has a number; it relies on the grace
> period that patch 1 adds before the bridge is freed, and on patch 3 for
> the frames the bridge marks. Patches 1 and 2 change the same exit of
> dsa_user_switchdev_event_work(), so they go together.

net-next has closed and this did not make the cut, please repost after
net-next reopens (second week of January).
-- 
pw-bot: defer
