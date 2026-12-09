Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815208;
	b=18vLbpl6mN4sp7u/BevlomMO4PJXsxS9jlH1oPbE9dHfPLUC0y0FlZEnLhpFoT+5HD0D
	 imYQ0m6qCwOZGP0l4uWfQXZcZ21sU0UONcMLRFZ+bZB/OrMXYUQz+8DTefsIXphew+oTw
	 DYjIEBzhaFIv8Qw6nOyFsfTMeH5akpcNRJht/Ccp9aGZ9H0/xq5C/eKBl+8Zduv3FP5Ii
	 2H2aV8vGvZ0cKdsCaVy57wIvORVqGy/mQAPzAS3PWyQQsUNWJdNY3ExMum1B26IVkHqp7
	 cjFnf+xIaHxlktV6s09vn7iadk7UbezoILV5jCbJcX6yyqi49jvV/qVLJxiToTdG5+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=k3PWBNez34huDx1z12M48HXevRm7ScCTurbVt9DyHOI=;
	b=PU9ezQ2KwxxfvthWSgdm0npbtF43VRQPT+iQbal0Vjp4OlvnrNbYmN/1WRWSBcDjKZ9u
	 jzj+eEAqcOWFgbpVSeI21tYDj/dN4fofRxO+2nUATT4cep0wtrLIAOzsGF2PN3AIKK14Y
	 Pd5VLiWUJPjhD/FW8lsnhZ7OKh5SbU+8eRnNvzdkHpbY3u8d8sHKAxrl1Ido4cRfvK2fP
	 gKyHn8fMCUqbH+U5Bosr0/d9yDs7hQ8VURbDAhZFjjtrRiL1JFnB7gU22DJ4sBucgE2Jg
	 lXmvNCUNib5HmcBaGciHTYv3wUUOeOSB4NvaTFXm65ltIlAGzXvqZ6CfRXpUwAlUtIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdszHvqb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCB8606A68A;
	Wed,  9 Dec 2026 11:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdszHvqb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD13D1F00A07;
	Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796815207;
	bh=k3PWBNez34huDx1z12M48HXevRm7ScCTurbVt9DyHOI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SdszHvqbsdesaT0cCF2t3PwAfTbmTTnndXznePpIvs+q8UNwmyJS+Xh6E3YxPlqJ7
	 GjPPp13e2DNB1JTYVlZhft+QucSedGh8WL1x300mjiFsLaagGTtHY2PxgznIOOudjg
	 j1NY8hwR7MGJZ1mVT/cGTomTFUaYigFUsNmQSHxyKkpY68CIv6JyKlq6qZC93kBMyc
	 ziEKEVB5VvLeF3h/MjV2XeBlAiRtCwqTnrD3AbaGFc+0yT9HrkT0KWjhJ4LoXdSaEc
	 v5w/XH6hUHU3SlG8SkPR+THLi7eYLGrOI7NQ9o0Pp/yh1xzyXGHPpk8ApQHY6URg6k
	 XmvZLpEIDH5Rg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C193808236;
	Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net-next v2 0/7] net: dsa: microchip: let the bridge
 decide
 about link-local frames
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179681520665.1811267.14036304695674159150.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 11:20:06 +0000
References: <20261201-ksz-stp-link-local-v2-0-5dd1201d67c6@pengutronix.de>
In-Reply-To: <20261201-ksz-stp-link-local-v2-0-5dd1201d67c6@pengutronix.de>
To: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: woojung.huh@microchip.com, UNGLinuxDriver@microchip.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, daniel@makrotopia.org,
 horms@kernel.org, f.fainelli@gmail.com, razor@blackwall.org,
 idosch@nvidia.com, netdev@vger.kernel.org, bridge@lists.linux.dev,
 kernel@pengutronix.de

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 01 Dec 2026 12:59:43 +0100 you wrote:
> On networks of KSZ9893-based devices, we saw frames take unexpected
> paths and suspected a loop. With STP off, the KSZ bridges could not
> help to find it: unlike a software bridge, they did not relay BPDUs,
> so other bridges could not detect a loop through them. With STP on, we
> hit other problems, fixed in net-next by the series merged in
> 6e0542a18a75 ("Merge branch
> 'net-dsa-make-a-shorter-bridge-ageing-time-take-effect'").
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/7] net: dsa: add dsa_link_local_offload_fwd_mark()
    https://git.kernel.org/netdev/net-next/c/f423add7ed49
  - [net-next,v2,2/7] net: dsa: tag_mxl862xx: use dsa_link_local_offload_fwd_mark()
    https://git.kernel.org/netdev/net-next/c/8a5d855c0a49
  - [net-next,v2,3/7] net: dsa: tag_ksz: do not mark trapped link-local frames as forwarded
    https://git.kernel.org/netdev/net-next/c/c64749be9950
  - [net-next,v2,4/7] net: dsa: microchip: ksz9477: do not keep the learned port in FDB entries
    https://git.kernel.org/netdev/net-next/c/b463d49d4c1f
  - [net-next,v2,5/7] net: dsa: microchip: ksz9477: do not learn addresses on the CPU port
    https://git.kernel.org/netdev/net-next/c/924c9eb13abf
  - [net-next,v2,6/7] net: dsa: microchip: ksz9477: refuse FDB/MDB entries for trapped groups
    https://git.kernel.org/netdev/net-next/c/77778ca764c9
  - [net-next,v2,7/7] net: dsa: microchip: ksz9477: report the trapped link-local groups
    https://git.kernel.org/netdev/net-next/c/89f60efc4f95

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


