Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734409;
	b=4jXCRbDjY3v/CifSRj/1449LFFQx5WWrBp2WHI+9hZp/JhQKmv5IGFOJLr1YJet6QJ4N
	 ZoLrnGk2MMciPNyab6y9lXNgJitrQCIImyzz63c4Bvth80oBCTdXWseijjrvYaHhVTUFu
	 drupXbYkTTW8QQtOl9eHI4EQ511Wqm5lpb6ZRuhRSMW3CbW7DGeg3FkFdsof6JMqK2rb/
	 oNh22fviKnXV2cfsXEfi/f3rbM4DpGmN30UqDWzQpDNTwizhEOfqpyvh3o+g5iAx0bv3i
	 lefOnkLIzTYNSCcxEm3GyRexqawNsB/pw6RMZTlorg/hFo14sRLgn0y43R5nVZt1ntw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TllfzNSkWJul+X8bkw4Cy6tv/q2k4SJfs572pLS3s4o=;
	b=inQUTW4xdSFkq7fi2kcKwx2B9f9bHH66P7ZvV+izord20b+fBZ2MTpMFTj7R7fajQ/fN
	 OdJb8nkSTLQBacTJhT2KMrWDCp4ofYR8s8GzQ6QyvBxPIRjJQ9Jg0R9/y6aK7OP9h6Dy6
	 fsjSQHYG6D/VJC/5Qu0PV4bN2yTUgRFuno65PXbYh966yanrDXf6ybgERi6ReMUCCrtKM
	 KPRMhC0E2RDYi6qEDVM/4zBmfkFsmZ+tfXC2+kIFGSuOQbcnOm7FyvocBzTPkuO2Kbe8Y
	 TJqaVuAQCNxHhWeHuUd+e9jB5oGkRsAizTozGgmoYDhDHETddl3l96vsvoS2mOmpuWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7htF2t2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7EE606A31A;
	Sun, 20 Dec 2026 02:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7htF2t2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B49B11F000D9;
	Sun, 20 Dec 2026 02:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734409;
	bh=TllfzNSkWJul+X8bkw4Cy6tv/q2k4SJfs572pLS3s4o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L7htF2t2h5RbzBuVS5PnM1P04ZSeVXPEMG/WF2USjqdS1KbVCL7jon/2sdn+hgfgd
	 zkQY/CjMlQaMTog4aQI3UW3eXM+7Jf0NejIRCDQK7IYxpUH7GKsVMVBttadNuGABx/
	 u24syXfy8iLwsBT9fLEryzHsBehCDQQGWlfA6SCVkezxQasogijhqPfVeGc8POGMQr
	 n8k50xS1nRFWGBYBYiURKTOPCYoFtI8TFpqqJByI/p8oH44Cu81JoxN39KnwZZYaDn
	 2gW7mkLrllHPdB1c5F4oRmxtxd4UqEHyLq5YAUmMGCZX/5y+9AD2xv26W/FyzFkgxY
	 xIEJtcpnWfKbg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC7739D5FE6;
	Sun, 20 Dec 2026 02:40:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] bridge: match the leaving host when
 shortening
 the group timer
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773440828.2583897.7718193221672216422.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 02:40:08 +0000
References: <20261218-bridge-m2u-leave-v2-1-2e00a0a3a84f@gmail.com>
In-Reply-To: <20261218-bridge-m2u-leave-v2-1-2e00a0a3a84f@gmail.com>
To: huanglicheng <a2071264258@gmail.com>
Cc: razor@blackwall.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, bridge@lists.linux.dev, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 18 Dec 2026 15:33:32 +0800 you wrote:
> From: huanglicheng <a2071264258@gmail.com>
> 
> With multicast-to-unicast enabled, a bridge can maintain multiple port
> groups for the same multicast group and port, distinguished by source
> MAC address.
> 
> The final loop in br_multicast_leave_group() only compares the port before
> shortening a port group's timer. Unlike the preceding loop, it does not
> use br_port_group_equal(). A Leave from one host can therefore shorten
> an unrelated host's timer to the last-member interval. Without another
> report, that unrelated host loses its membership prematurely.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] bridge: match the leaving host when shortening the group timer
    https://git.kernel.org/netdev/net-next/c/37637ba8d441

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


