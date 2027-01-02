Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874996;
	b=zJK/sNtewoFO50cODqLMmyReVbAzyka3oszwQLIQo1fu1wQ3dsBbyUXX6njNzoQnsUD+
	 Kz3moO8vBctCxdua5Ku+z7GpFutaOdigAqHEbAp+Iwr2Kq525ULgJT5R8qv8o7IDO0Wep
	 jkdks+ShNcQaiBsJ/YV86UAv0XFnh0OEga6pg7r6G0vbsr+VdBoFrrkcC54yCZX7jqOz5
	 BzZn73Lme1Qo7qgZcSz7Z5Jbu0xprXmeENV50eFBQaVDYLLP6Ex//WT7IcaZ9ro3HSnLv
	 w94gntGuMWMcHhIuxShcVQExm275YBwL+wyGuiXAi6SN4Jds9Ob9aZDNkZja81pDiog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p+6MZXkQ9BVuOM8FIag8z3nAZKEBKoZpEms0TzU86ME=;
	b=AMsWQk1qZv6r/2a2EUgF7/kunLQfRAAlcqtteZyR018gA6PO1MHEX8mFXg+Mo9pfwIIZ
	 5zrsOLrVtJwVkcq4luQTuo6chqfNrl430P8O4zbxPhPto8JHNkS14cVBhdFjmmAUbuz8q
	 E3BMItI3uiSUKFNgJZS2zuxcA9Bxz3KMW0WiLG/3z2D8TDE90scmzQuFHarqgyV1qfc2Q
	 JX0JbefP7xf8IXbqywFgkUir8gG3wxrZ9qgFoXGuIoP7iiA8zCrjcBPf90gYRMxRBwYxD
	 vfJXZ8MfK5mYf6qmJPmpgsestWN/h56mwMoOFfxAwH5T6ROZ5h3KvIviGgApwu6y8ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=QZyy2AlR;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452C7606A683
	for <bridge@lists.linux.dev>; Sat,  2 Jan 2027 07:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 452C7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=QZyy2AlR
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so65801965e9.2
        for <bridge@lists.linux.dev>; Fri, 01 Jan 2027 23:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798874994; x=1799479794; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p+6MZXkQ9BVuOM8FIag8z3nAZKEBKoZpEms0TzU86ME=;
        b=QZyy2AlRrAcZu/C/ODZyRsAC6pNOUoUEss9P2d+ID7tVB5/Bzu8XDaHo/s7ADOrvtu
         z+zHmsZWp9CefiMTtHLOTWuW+s47K6CyEnW4uja64urbWKrLDK0YHJ8C2M6aD+XESas0
         L4YDYOB8dwqKUTkBxk12JUgQQ8be3W6LeEZhWR9GiOi0629bmtMcQopobMmtfzlpJaGk
         8JAJjpdMMGIWYpDxiCih65pwsGGvu8gWJAXj85lCqTLk47qeK4zMNXsSKeRWZKFfi4vh
         X2JKyShZNyngdJRblKiyQMQLr+KD+xjDH2et1VxU5xFC8RGsY1puskbfgKZFygcdojn/
         BGmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874994; x=1799479794;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+6MZXkQ9BVuOM8FIag8z3nAZKEBKoZpEms0TzU86ME=;
        b=xwgk+qcFuCC+i8viOzMWXP5sUuyjq1yYH8KJC+cbaZ0qS09Uhv9QTCsG/PumAAeahh
         EW6zXOL1OCCFMPfgo+RaEZfmVwtnoGwdjynmWuoM4DY0CiApvCBe9j0w99WqH+boMmxy
         AVXYdRxzDXjtFcdH9B0LY0x7TgqW61McQQhil/MudgLE4wflgTm8VKZm/RSU7OdbcWyi
         2BQsmmUSsgBf842lZKk6MoW0OHLTNwZ0rRnccUgnmusaIE2mz8VGL5a5dYJ9QP5Ss1gk
         nFYmdobX+r4AxgawsBc9v+qH5zogqDSU+HydwmH6r43QDan18imCgvzPhpv32I8/npgz
         HwvQ==
X-Forwarded-Encrypted: i=1; AL+hErGtSyQAyXH97TlB5DyhtiBR6LKVNO8bRr/sDQSrKaD8YCtvKWUWwzehBgYoztyjfiXCRYQt4KM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHx5KvlddvtJ7EtjuXqX066FJnxGQcc0THnNg84yJyOaX55jwGJ
	Iidj9fWECE7BVY10Gu0F9xzY0jjG4fqvTuGcXTGjEr2zAvruBiA9E61mGX5tcbW+Zio=
X-Gm-Gg: AZFdTZeSVkinT48R15wuhmbNPXgyVFy626YERPiOGskjIFyoHInqbCGckrn9BJktzLd
	xY+KDldSELHE7QWToqpdk1Cn05s1pcwMp23vdzKKgdOGF8YXqBr9VG5pquZjCd0MrpA27hmUnml
	FtcVGVnfmcAADJTQ2qPup/OY9g7VERFvOekUJ3Y1XvyTrqXfuqZa1dOVgu+s9MdZoWQeuggmtwv
	ETUccN05SVj9kAZx4ckv3yeL75aSfvJVHCy9OBz4WprUTQGvrOyaNHBkB3qhOm5oTc6FdnBI2Dh
	d7673cFtwrAm2Gxe+peJQ7aZwykIM6FGnhRpy0rSylwUWd96xuUIX1fBpwKDi+fLu76hE/fZYau
	/FQX35OrCNoA8SdkFTZ/50GUDI4AFU/yxgH8jOIerkYHYQxdMzv7v7/+Cuf2/+RMxd52XgK4NRs
	ji4vFAqgNQFGh5x6AFPZourqRq/k/8nylhDU3EAZwz/vh+kCGgeQ3JrihhGlFze3LFmFNAEefmH
	OZqZ3TjVHZy8TwJrv7sO0Sb1NFzxPOX+GMLl2HyB9/A7Ruad71DDZ3sbV3GqhFhESKCyM85CaZq
	MulDFH9Kgkj9iA2aGhJhhOsmboOHNHKk1DG0GVSxLIapBRJTnRSHAwW9KeLHi3j+emW/gTDXtba
	TdVFo6cgxqo/dNl5mZOn39kob
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr565851825e9.27.1798874994009;
        Fri, 01 Jan 2027 23:29:54 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm705145995e9.2.2027.01.01.23.29.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 23:29:53 -0800 (PST)
Message-ID: <24ec7db6-202c-4e9c-9c27-337c22a00007@blackwall.org>
Date: Sat, 2 Jan 2027 09:29:52 +0200
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: bridge: reschedule FDB GC work on STP topology
 change
To: Tao Gong <gongtao0607@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>,
 Stephen Hemminger <stephen@networkplumber.org>, bridge@lists.linux.dev,
 netdev@vger.kernel.org
References: <20270102062752.62114-1-gongtao0607@gmail.com>
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20270102062752.62114-1-gongtao0607@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/01/2027 08:27, Tao Gong wrote:
> When kernel STP enters topology change, hold_time() drops from
> br->ageing_time (default 300s) to br->forward_delay, but br->gc_work
> stays scheduled according to the old hold time. Stale FDB entries may
> therefore not be purged during the topology change window, and become
> valid again once it ends.
> 

[snip]
Hi,
The change looks correct to me, but I think it should target net-next. This is
quite a corner case: it needs the in-kernel STP, an indirect failure (local port
going down already flushes its entries) and a receiver which stays completely
silent. The entry still ages out normally and it has been like this since 2010.
The patch also changes behaviour for everyone using kernel STP, so I'd prefer
not to rush it to net. Please drop the stable Cc as well.

A few more comments:

- Mention in the commit message that every topology change will now
   flush dynamic entries idle for longer than forward_delay, causing
   more unknown unicast flooding. Kernel STP has no edge ports (unlike RSTP)
   so any port going into forwarding can trigger it.

- If the topology change starts while br_fdb_cleanup is running, the
   mod_delayed_work at its end can overwrite the immediate run with the
   old, longer delay. It's harmless and hard to hit, but rearming with
   queue_delayed_work in br_fdb_cleanup can avoid it.

- checkpatch complains about the Assisted-by tag:
     WARNING: Non-standard signature: Assisted-by:
     ERROR: Unrecognized email address: 'LLM'
   The tag is no longer used see commit 1e035297ffda ("docs: remove
   Assisted-by references") and drop it. You can describe how the tools were
   used below the --- line instead.

TBH although it is in a slow path and follows the standard, I'm not convinced
it is even worth it as the side effect of more flooding during TC would be felt
more than the fix because the use case is very uncommon. We definitely need to
revisit the GC cleanup floor though, I have a net-next patch that would avoid
too many unnecessary calls per second in some scenarios.

Thanks,
  Nik

--
pw-bot: cr
