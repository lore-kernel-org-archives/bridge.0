Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573223;
	b=efmTgoje+/YrfEaMY1ODkUWY2fJFSDqxEv3NEgL5005cMqcslU7N9JpSo8bqMv7A4+1S
	 p2Pl9R5FPiGVonX8EvFSzl0BrsFeCMcleVv7O1RI19KOb+r1+iJSfjF0cgeNIn5LG2Z8z
	 UQYEoNmnF3Kul/0q2QpUa2L8zynU2sdGXefOeJq8zPT44ziL9QqvGqVq0F+KthiPgNxQk
	 rV/gZPU0l86ni7Xz9rB6NQtuyAT0g28dNt75hwbRrZLPMgrCmUOPwWrpLkMCrOgU16Wo1
	 TYwOLIkB1UCvMWiawzwBZtTa15U6AjfHyxmao0PVqjXnUNCcenv1mHkBR6JqNHmM0xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573223;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=L/+9xUJkkHlmhugbH2aB4ZsNrUkilQQdXIXoyJq6tNo=;
	b=fU3MI2KpXwkbaSPH0uXQgwahXeO23xm5gZAJmZ9UaJ6kP9f81gZGXa70vtU0V2j0UMBX
	 TLO+QrYYhbTVKrIY5FGtq7TOZccPpu3m6YAHaDUP/tTqLQoZYlSD8mMh0ibAw4fAEiUOu
	 xMtevfJFJfrTdmbbSTQs3AUMr9tFrIQR+Y5/vvZdG5s9b3ECzbuncX+SL1X35erMspBY6
	 LnV0655XBW+6//fP+rJi5jtDeCPvpsVy5RYo2izks+yEBKi9WMw/Dk6yXIBB7i0YKXQ89
	 2D5gEocrAae219ecBpIxVLhQ+tKzHpp2ICwEpZgvyc2tptmVvPF62Mk5Ocmc0yObvxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ZRSee68c;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF5F606A31F;
	Tue, 29 Dec 2026 19:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ZRSee68c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=L/+9xUJkkHlmhugbH2aB4ZsNrUkilQQdXIXoyJq6tNo=; b=ZR
	See68ct7L5O2uQ9IFWKx49JvW6qr4X2uxgK9KPj9JoAVDdv2IIWnLXOGhk8dXtJZVYuxa6Zn1Ygfw
	f7S7KoYi9Ptej+FFjwLzIYkQ6J31D9VEw6bUHlVethy6Q7LkrLMWotT6U/ZmDB4AxawbZ08hQhH8O
	4bY5Gv7NR0pg6O8=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xid3L-007V5q-ID; Tue, 29 Dec 2026 20:40:11 +0100
Date: Tue, 29 Dec 2026 20:40:11 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: YAMAUCHI Hiroya <Hiroya@hotmail.co.jp>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"jiri@resnulli.us" <jiri@resnulli.us>,
	"ivecera@redhat.com" <ivecera@redhat.com>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>,
	"willemb@google.com" <willemb@google.com>,
	"horms@kernel.org" <horms@kernel.org>,
	"razor@blackwall.org" <razor@blackwall.org>,
	"idosch@nvidia.com" <idosch@nvidia.com>,
	"olteanv@gmail.com" <olteanv@gmail.com>,
	"dsahern@kernel.org" <dsahern@kernel.org>,
	"shuah@kernel.org" <shuah@kernel.org>,
	"bridge@lists.linux.dev" <bridge@lists.linux.dev>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [RFC net-next 0/3] net: bridge: propagate port FDB flushes to DSA
Message-ID: <ba5b72b6-2df1-4c7d-90db-1b88eab5d1ad@lunn.ch>
References: <TYRPR01MB12901B5719343C7DDF3A78AFD9223A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
 <8de22951-0430-42c2-a019-bb07a6498d5a@lunn.ch>
 <TYRPR01MB12901F905B94686749D16C14F9221A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <TYRPR01MB12901F905B94686749D16C14F9221A@TYRPR01MB12901.jpnprd01.prod.outlook.com>

On Tue, Dec 29, 2026 at 05:45:02PM +0000, YAMAUCHI Hiroya wrote:
> Hi Andrew,
> 
> > I don't know RSTP too well. If there has been a topology change,
> > shouldn't there be a call to port_fast_age() anyway? Or does it
> > operate differently to STP?
> 
> The key point is that a topology change can occur elsewhere in the
> network while the local bridge ports remain in Forwarding state.
> 
> In the current DSA implementation, dsa_port_set_state() triggers fast
> ageing when a port transitions from Learning or Forwarding to Disabled,
> Blocking or Listening.
> 
> However, receiving an RSTP BPDU with the Topology Change flag set does
> not necessarily involve such a state transition.
> 
> For example, I used the following configuration in my hardware tests.
> 
> - Port 3 — old path to the destination
> - Port 9 — new path to the destination
> - Port 13 — traffic source
> 
> All three ports belong to the same hardware-offloaded bridge.
> 
> 1. The switch learns the destination MAC address on port 3.
> 2. Unicast traffic addressed to that MAC continuously enters port 13.
> 3. Port 9 receives an RSTP BPDU with the Topology Change flag set,
>    simulating a topology change on a neighbouring bridge.
> 4. The userspace RSTP daemon requests an FDB flush on port 3 via
>    brport/flush.
> 5. Both ports 3 and 9 remain in Forwarding state.
> 
> The flush request succeeds, but no state transition occurs to trigger
> port_fast_age(). The stale entry therefore remains in the hardware FDB.

Thanks for the extra detail. I think the commit message could be
better worded e.g. you said:

> This series passes explicit port flushes from brport/flush and
> IFLA_BRPORT_FLUSH to switchdev

When in fact your are actually implementing:

  This series adds the missing offload of brport/flush and
  IFLA_BRPORT_FLUSH to switchdev and down into switch drivers.

What you are describing are the symptoms, where as this describes the
cause. And then it becomes more obvious the change is probably
correct. The symptoms are useful, but they are secondary.

	Andrew
