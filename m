Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634016;
	b=Whgh0Wae/vo90fnNhHXkKCdHjsywMrY11fvdjRFHf4MvumiPeUp8plKMnLNexsQdo61L
	 6ITEuNB/2b8F1Xc3CpM+c/YbGIx7/I4nvVwZ2P0XdsFL5N4bmHeQYi92wZkFpIqZVWj9c
	 qEkv0m59u7o1qcYYjRdO5Vekdiqlcj2EWzjhhe5Rt0BMHEh21gGgsjlv8EnHMFi8XS/aN
	 bdA0YZ+7UedYxJ5gnGcDBaEdGaNt29Wb4zysyEWx3zsSAx9ry59qjEnZax3pkYl85AMB9
	 MqqDmsaKf14H14xiq5Whv+Fw+ZHgRyoW1iFY17bdV4A+QJnY9rCXDbJNaMEefpb7WVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634016;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=58v6JpfRbVTw8mlj8utFtEHu1e9SSvg5tFqu5Oi52K8=;
	b=RGfjdsqgUiKTBp9jk1txCjJ+HGTm1maMVN4f6cm7wn5QZILpZywmB2pJpHt+xB81qU1r
	 iMAPRzh4ZwQTE9yzK1NwnOw4R6d7Y0O+nTwDTo0ezb4XF1RUb/zV+If9bZp/ZI4G9Mx0P
	 aHFtOSqtpg/itJa58IfxoZjSm0SrC/N045noXebC+0BBWlZNKs0eZE01rxejAozCxZcM3
	 UGqJSvVlzuLCUTbcIXtmweYrbe8oSy7D+kJp9Z3NuCOP0wiRU/U6MfwMIW70hLUOV1tey
	 FSQOkB5IgHm2xKD0c9yYGsOIai0OJaf5ZGkCOyYoJqxNTIojUkUUdf2PtNGu0QPFpLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C616606A335
	for <bridge@lists.linux.dev>; Wed, 30 Dec 2026 12:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C616606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-592db0bd5b8so2258056b6e.2
        for <bridge@lists.linux.dev>; Wed, 30 Dec 2026 04:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634015; x=1799238815;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58v6JpfRbVTw8mlj8utFtEHu1e9SSvg5tFqu5Oi52K8=;
        b=IKeqK5OD6HGp7W3zDDQ9jNN6/lGRVGXiW4FVtNI520+3MccCsQXJ0CuP8uIfbqie06
         /rAl89IybN3yf2YY92gft6OTOZQmjjGRbCWq/XGzhUEJa4A7pATUxW8tHMahnmOkGtr8
         s3MmptjC8YvhpFv8eLO5u3XVF+w6qTmpbYmDdOLEZI2UIGNxHbuQZvaFpA59GNOtiVqc
         AMwYqzcAWJb5fb2u03XVFUxMbuc4wdzs58+rFe5VDXxOwB3zIeEu09BcNQDH5dB0hE8R
         xdGU87Y1fqFD5bNUi+A9nNimHXJBRb8FRAfEwNkoK00aq6XvFUYAXYRuhidpmJdWh6yP
         ZfEQ==
X-Gm-Message-State: AB4q+uEXkNEMXjwUc2QwU/uB6G009jXwinxtBMzgwvQqDDw26c3NTtGg
	IhTqaeNRocAuFYsvFnHFHn3BfPYRc7gA+mBJLNaGpwlMW6slPgQ8lej4zjX0LcRYS4gxmb34aiC
	+W0S5kA49Z9p1Ps0+XeA3KANEO5ZMvlr47c1vKY8QD4Q3NRGslFelkXOjjmw=
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2387:b0:572:e0b1:18e3 with SMTP id
 5614622812f47-589a333f853mr22518405b6e.37.1798634015332; Wed, 30 Dec 2026
 04:33:35 -0800 (PST)
Date: Wed, 30 Dec 2026 04:33:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b34fa1f.2bb10d91.2b21c9.0276.GAE@google.com>
Subject: [syzbot] Monthly bridge report (Dec 2026)
From: syzbot <syzbot+listf3b4f7bf99a358deb041@syzkaller.appspotmail.com>
To: bridge@lists.linux.dev, idosch@nvidia.com, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, razor@blackwall.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello bridge maintainers/developers,

This is a 31-day syzbot report for the bridge subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/bridge

During the period, 0 new issues were detected and 0 were fixed.
In total, 6 issues are still open and 47 have already been fixed.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 65      Yes   BUG: workqueue lockup in batadv_tt_purge
                  https://syzkaller.appspot.com/bug?extid=61b202fdc410840f0198
<2> 10      Yes   WARNING in nf_ct_bridge_post
                  https://syzkaller.appspot.com/bug?extid=a8ba738fe2db6b4bb27f
<3> 472     Yes   INFO: rcu detected stall in sys_unlink (3)
                  https://syzkaller.appspot.com/bug?extid=c4f62ba28cc1290de764
<4> 457     Yes   INFO: rcu detected stall in sys_socket (10)
                  https://syzkaller.appspot.com/bug?extid=de8e83db70e8beedd556
<5> 212     Yes   INFO: rcu detected stall in br_handle_frame (6)
                  https://syzkaller.appspot.com/bug?extid=f8850bc3986562f79619

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
