Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006010;
	b=HwHaIZS5yJx4tf+qgZmVhQKBU7Kd0cXx8xppAV1+WdAHVmrbuIVDxZWDYliKlxUYy4DI
	 J5VrkrhjKkWf33B/ggPu7fIwxmV1qes6agQasA8WesM+Rc/SvIRgthHTvPCeeLGlW+Xux
	 T64KfwH8M8v7WTL2NMgTEhFJaKCDnVIMz6GH4R4j1fKIa6rR7XlL+j1q6UaNFAQQ9fFOt
	 hxcMZswWHO8bxi+vpXC9p9CRkoqXRUZzDuNI+a5b+qQuc3jMIcVrOfX+LmTK/gDWp0igj
	 BXXgw2GJ6hRq6EzrCFV1YsjH0c7T9As9VLqf8OYs3phFMoeU2Rpj3EANJq5qP80ERmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1eosvQR289mOT+z7Dkz9BBZmLbU8/UW15m2euuVswNs=;
	b=NxhNWnqA8xk+ZEdEKZsS0BlGugKQ2Q54OY1kd8hqn0nUPmY/5TBLEztTw7WnvxJ5RIew
	 nzp7jM2ugl2t7xwkC5plnph7SBxYV1T96R2/b01KSAHQ8w+yQbUMUXaM8lecvRqLKpMEe
	 ZACjqbpWbM0vbsLpUDfPXac1RkMYnJ7NOL3M/LH6qWIxs5q71oHP4R7jJKY7AX74w7fbf
	 o4KussIbL2A4+R4sZwp8aXB4x5l2ibTRCMWiLJQASP35c7eJvck/QlmZPHd0V2kVEL2g/
	 izJq0+3vc/4YD/CqmqL3SkDiXp0BLTztBjtoLDxU1h6TqFju3or9fYaFzBYox44RwmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFXpmGGl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B797606A33C;
	Fri, 11 Dec 2026 16:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFXpmGGl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38F21F01565;
	Fri, 11 Dec 2026 16:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006009;
	bh=1eosvQR289mOT+z7Dkz9BBZmLbU8/UW15m2euuVswNs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hFXpmGGlx3LXIObGe+QRaiO1Ixy4Ccw0oNj+tbW70f6kmEjEc5bucncnbbaYrmgmq
	 H/tlit+Bi1gJTtGMQ6TnFi6KxdreoPtz0+gVVolGnpewZu78ekzmp8RkQOladPTBil
	 WTW1p/xmRVtaK+/0jAX011RoOwoSCDHa2hwI8Yewm6ODndi4mLmxjw/CAheq+8qATU
	 D2pFXHfe3oiJWFJXlfVUG0sXt6M9mZDUIVOQF/xOtMUzgaExgXHFB6zF+pY2inbeTp
	 v/KzdsCg5aduFBCNi2go+rQMBWEJJ7tSP7xxNQNPInCAkPaq/jF4X/ElbYa0O0TV4L
	 xHxaQkVZZBWyA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B57391B055;
	Fri, 11 Dec 2026 16:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 00/13] net: Report requester's port ID in FDB
 notifications
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700600840.774357.13197622671503399288.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:20:08 +0000
References: <cover.1796387296.git.petrm@nvidia.com>
In-Reply-To: <cover.1796387296.git.petrm@nvidia.com>
To: Petr Machata <petrm@nvidia.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, razor@blackwall.org, bridge@lists.linux.dev,
 idosch@nvidia.com, aroulin@nvidia.com, mlxsw@nvidia.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 4 Dec 2026 13:43:43 +0100 you wrote:
> Every netlink message carries a port ID in the nlmsg_pid header field. The
> port ID identifies a netlink socket. In a request it is the port ID of the
> socket that sent it. When a change that results from a request is
> announced to the multicast listeners, the kernel puts the port ID of the
> requester in nlmsg_pid of the notification. For changes that the kernel
> initiates by itself, such as aging, nlmsg_pid is zero.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,01/13] net: Introduce struct ndo_fdb_parms
    https://git.kernel.org/netdev/net-next/c/150ee89761fa
  - [net-next,v3,02/13] net: Pass struct ndo_fdb_parms to ndo_dflt_fdb_{add,del}()
    https://git.kernel.org/netdev/net-next/c/1f356b609ba4
  - [net-next,v3,03/13] net: Pass portid to ndo_fdb_get through the structure
    https://git.kernel.org/netdev/net-next/c/77ea3d14e988
  - [net-next,v3,04/13] net: bridge: Pass struct ndo_fdb_parms a bit further
    https://git.kernel.org/netdev/net-next/c/9c89590c320a
  - [net-next,v3,05/13] net: bridge: Pass portid through FDB notifications
    https://git.kernel.org/netdev/net-next/c/ebec4e3729b8
  - [net-next,v3,06/13] net: vxlan: Pass portid through FDB notifications
    https://git.kernel.org/netdev/net-next/c/1b415535bfb4
  - [net-next,v3,07/13] net: rtnetlink: Report port ID in bridge and VXLAN FDB notifications
    https://git.kernel.org/netdev/net-next/c/f94c5778b1b9
  - [net-next,v3,08/13] net: rtnetlink: Report port ID in bulk FDB delete notifications
    https://git.kernel.org/netdev/net-next/c/f1a88db18f67
  - [net-next,v3,09/13] net: rtnetlink: Report port ID in fallback FDB notifications
    https://git.kernel.org/netdev/net-next/c/7a0e6095f684
  - [net-next,v3,10/13] netlink: specs: rt-neigh: Extend the delneigh request attributes
    https://git.kernel.org/netdev/net-next/c/20580e402b0f
  - [net-next,v3,11/13] tools: ynl: Add NLM_F_BULK
    https://git.kernel.org/netdev/net-next/c/2dd7c0f19520
  - [net-next,v3,12/13] selftests: net: lib: py: Add RtnlNeighFamily
    https://git.kernel.org/netdev/net-next/c/ccbaf0ebd982
  - [net-next,v3,13/13] selftests: net: Add a test for port ID in FDB notifications
    https://git.kernel.org/netdev/net-next/c/5ccbf4edf375

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


