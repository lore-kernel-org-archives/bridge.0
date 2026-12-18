Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636011;
	b=rFQrggPryyKmRmUF27/vAI6yKWzTPPx9oqNE/kccUdRrgtR3Pj1W4hx4/W11nfgPzB8H
	 lmwQ5l31eeOcpp1IeWI2oPhDJUuGLAAPT6EICjdF4vy0s+t07G3SeXyRnxdxlvCletAMN
	 CZXrbqZU6c15tmahSb/R2ZuYfV7aqB6l/bplS5RPzSwVTkSvWAhYX173KJGOfqTIl0I5k
	 LQrLFb1mmw8oCKFNd3sGsKGXpyVXNZjYbhUmhqGQs8QjwAD6R0WOOM7S4lN1167hry/bI
	 ttYdFuXiKymW4p6ji7yb32zy9rqiym1VlUbgllgmK1IpMqAAGZOQ0/GYOBf3S9nY2oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=pSqoJGAXxQNo+ZyJgug3/haXGLB1bCPVlZhrSMbJSUQ=;
	b=LE7I6ltpSphpmg2z+tVW+hw6/B0r8Puw6IBU+gOKJpJ67LZ1fALcYdFCJo8i7ORqIn2e
	 XIntCl4fBDxAk6F2ch5cxAeiLP3QTsQN0pcZ9ob+P18Qr1WuNkaN0nKN+rxrJqcA0FVgU
	 fwfIwQScYEQ9f2Wc6t70JyJdx88LdufdFWN+tEk09f2dRW3q2i4Y2pFnoAb17/IKjbWwv
	 +YVgokE7RIEQdBG5cVaH++JXS9AXGKhKUD749kSnfQKp5WjXoO4qxPKYESYbTVuTiBPK3
	 spQWN1SacrNcRbcau4cvLk9OaAtEdWHGhzeYi1T4p5YpIKXydux11WJAfnQVum1QBrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gm9hUrnN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290AC606A680;
	Fri, 18 Dec 2026 23:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gm9hUrnN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33FC1F000DD;
	Fri, 18 Dec 2026 23:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636011;
	bh=pSqoJGAXxQNo+ZyJgug3/haXGLB1bCPVlZhrSMbJSUQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gm9hUrnNDrEYhi/0CU44HgijCEeAKBHUQHTPDmJNA+m9H5+kJlzd7nK21YIyAs6/z
	 iKK7GC/vbyOfkJhDbkuWohlb35Cg2xTXGunacOfjNjued3iZKMY3js71VYqeURb6c9
	 GUX4S0LnluueyX5K0dMABVJM/WpDcEh5ScSj33/nlqN96cPlomkvRsrMSQAP6nssCQ
	 PZ+4R8LCNPhacAFY50cQE8IDG1g1+KZVbcPfnDn1tpRclOooS8mGeb1/+2wQBJUQY8
	 fhnM+Aok+M5cTNAq+1f0PjFrZBEbz31OjmHUzhvjS37V7yq9bdHrsL9M8NX2gwqJKz
	 0WXH0hJefcy2A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C48392ED76;
	Fri, 18 Dec 2026 23:20:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: bridge: hand the untagged skb back from
 br_allowed_ingress()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763600974.2024598.6019007464126411141.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 23:20:09 +0000
References: <20261211185948.931503-1-dingiso.kernel@gmail.com>
In-Reply-To: <20261211185948.931503-1-dingiso.kernel@gmail.com>
To: Ruibo Lu <dingiso.kernel@gmail.com>
Cc: razor@blackwall.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, bridge@lists.linux.dev, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 13:59:48 -0500 you wrote:
> __allowed_ingress() calls skb_vlan_untag() for frames that carry an
> in-band VLAN tag. skb_vlan_untag() goes through skb_share_check(), which
> clones a shared skb and consumes the original. However, the caller keeps
> using the original skb, whose reference has already been dropped.
> 
> Pass the skb by reference through br_allowed_ingress() and
> __allowed_ingress().
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: bridge: hand the untagged skb back from br_allowed_ingress()
    https://git.kernel.org/netdev/net-next/c/021790f6b90a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


