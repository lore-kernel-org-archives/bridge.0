Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806855;
	b=WGJ0G25vT1v9ktqvOwA2gMNXfRrx52bEWh50ctxuWgP7BRFqEssf0/GLE78YtZOr3Q+z
	 P0Bcj/MZza7Xp6z4LJgl1MzowYouZEGc3rDM2ZKN04K7lMCkro1DY0Mdagovf0am57Px+
	 uZ7vKXi4rYP14i94PQRY471Fshl4U7izxNKMBSNleofBXQlVi4ehDy7o5vsHOQa1x+P8H
	 2iK3uQkek+l0z1hg5Lt0e7/7hIEThltpMFKsuzuvtW94MjahkVZVGY9yxKADEzDH5m6Ek
	 DN2cqgq0vh3V3815yZPHztF0m94GipJ9gUXKu4qp8al+MKub/A7Xv8u8neYQw5GgNbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806855;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Jjl50vBFbK222tH/pvtaoVBUKXiJ3RHkM9emZ+KePfw=;
	b=5cIEd3FwV8TicFO/LjRCYGsAUMOpf3awWA/bQMBsFKJJ/2PPBgXc8eqdzs47MJDW2wGW
	 5rSMR7msZNY0ltJj8m5qUix9nefOT2GhbrFJ+WT0jO/Qu5a/SoIb9fzqRSk87wfNLjBXr
	 j7Xera65ViZ/lVIVlXA9ls9RTluhxLAadLPrbv0MFA16yHsVev5S4N7pNGQPMzdU1+Zvy
	 ++qmXWQuuZn4XkiJTm9T/x95h7LCsHLg9kofCRATt8HudFMhlRBPlLZfod+Q7sfka97K4
	 rsSajn3UcAhCjMzEDfNXY+5LGvMVgoibks5Ln1koMXCgXdCnIxw2fCuv85WVLKGXgow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34EAB606A686
	for <bridge@lists.linux.dev>; Fri,  1 Jan 2027 12:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34EAB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEBG7ZkSnTdrOWECAA--.7401S2;
	Fri, 01 Jan 2027 20:33:56 +0800 (CST)
From: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
To: razor@blackwall.org
Cc: idosch@nvidia.com,
	netdev@vger.kernel.org,
	horms@kernel.org,
	teel4res@gmail.com,
	pabeni@redhat.com,
	kuba@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	bridge@lists.linux.dev,
	willemb@google.com
Subject: Re: [PATCH net] net: bridge: use RTM_NEWLINK for VLAN membership notifications
Date: Fri,  1 Jan 2027 20:33:18 +0800
Message-Id: <20270101123318.2955220-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <876e5563-016c-4b45-967b-33687a233ede@blackwall.org>
References: <20261231-bridge-vlan-notify-v1-1-f6ec739fe2cd@ncti-gba.cn> <876e5563-016c-4b45-967b-33687a233ede@blackwall.org>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:MgGowEBG7ZkSnTdrOWECAA--.7401S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYG7k0a2IF6w4kM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j
	6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr
	1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvE
	ncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I
	8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxG
	xcIEc7CjxVA2Y2ka0xkIwI1lc2xSY4AK67AK6ryUMxAIw28IcxkI7VAKI48JMxAqzxv26x
	kF7I0En4kS14v26r1q6r43MxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_
	Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x
	0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8
	JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIx
	AIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5HOJ7UUUUU=
	=
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMAAms2BWwY6QABsG

Hi Nikolay,

Thanks for pointing out the UAPI issue.

I overlooked the fact that existing userspace may rely on these
notification types. Changing them could break compatibility.

I'll drop this change.

Thanks,
Zeng Wenzheng

