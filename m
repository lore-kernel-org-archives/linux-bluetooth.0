Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796506328;
	b=ISocOjhndkwErOhqKDx3uRG4Ns1Z1ip73FdruJiHbpMVZmqHp3/wi/CnL/p0JJswXYYN
	 zyVry0zXW5Fms6PsnCkrYsHXP4gWceGSv+NCE/RJqlIkzx96GTIGQfEvlcL+NjbRqiks/
	 moh8x09QgudNEhH6eN7SDs8FpDIUWycW5UuXNI85RJnOJQ1jbONPKcTNLHRaSGzbOvWgo
	 n2wjA7T4qIQ5Hx9ltIULJ+8ktRxKGohd3gFAIJtQkVNxg2Lb2uI0+FnlPK7BehaPoPPTt
	 vkHQkt+JJ9yMFG4jPBG3ijio519mB8LoLzTCS654X3ybzxTpJXn4QX1mCA9NZIvdCYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=0DLIgbTBdtXTwfPblHd7RQslpUrC7khrHcSm9Jxa30s=;
	b=Mib4TwJC0C/K/v2GM9IAVsm6BPVzY9nEPr1vJAVJTnIEaLGu3gRZG6apC9h3559YZWRH
	 U+IS+L9GO0y+f3ZCfQznhyMwWZHPc1MECrioO7NluepytiFnw2VwlqfQdzFWqMBgTgQNa
	 hBMoXEHekFb/3QYvkONY9ZHhetj3ZbEs5pdegyUa4tVG5bKYvXa5EkANelkwaqX3797D5
	 YO0nH6L2fAJ6JirYHf6bfubqHnPNKsu/lWyQ/PxyDwW+LaRR/WRsB1kjvxk6WqHktK1FN
	 YU/KsI8AxXv9d4Ooo9od2fxsRDOhJQKu92pvE2CbyaqSPTuolcavrpLT+HOH9h7nBrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbqEE6ZC;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195C2606A322
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 21:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbqEE6ZC
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-53644ab1f7bso19183551cf.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 13:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506327; x=1797111127; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0DLIgbTBdtXTwfPblHd7RQslpUrC7khrHcSm9Jxa30s=;
        b=AbqEE6ZCQW8vD7ONDS1BRRssy0KJC58zOudEKRLNUa5tv4wp8h3p6d0pl4VKMXNuDy
         jaZhe15sVDgwm5KXUgqk6SURgS4/pG1E//FghbGG4c0K2kVMe0O/NaAUSSh2W/k0P+ne
         izV8lfrFlCWHpghIAfn9B7W0u8d1249lKKwHo65Bxq+y1fg+R8avpuRGc7YUXnOqGM2f
         Ru82nPXVDpTmBZr8BNcskoyYrhVAKQth4JbZoobByqkB190DxNliYevAyLyUCP9o5IR0
         jMX1mKK24eDOZyXspvtXMSKLIeZsutmt6LaBM7YiSyp7KhjBj1+OwTySpzZLHmScw+c+
         y2KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506327; x=1797111127;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0DLIgbTBdtXTwfPblHd7RQslpUrC7khrHcSm9Jxa30s=;
        b=Cjm4tcHycONDRJaShcSaRG7Xxr8dX+9eaF82Ws6Y1oBzVDZll9ciyUvQWnkdIiXmS4
         zzA0xp1IkyRqwQC0R+BAduGJm+S4QL/hrysv+X0IYjljUtl+5o0jGw2GPXMIl3a4fA6Q
         W+oljaW1oyC8Wt+cMM7IB2/wbs4XMts0DYKSsuckVPt2HXrXHLw6A4eiJ8/f1dYYeNhD
         M1jXzHRVgGrxlmX5TLUUQjmmAe5cPbYiI+SIWx/D4kY4tfUoG4H+fkxu9xAsN9yPv38p
         ZuUsqsi1x01EEeZKlobeCuNLrXLjPOpq0hf6Gz3Ha0fE5gp+sFW5QwsZQslFff2/IPc2
         Szqg==
X-Gm-Message-State: APuU4Z9Zt7tT/Lwq7pF1wbNod6fjK/tSsX/LsVQZiy47z3W8Bp3lcMv5
	7LJ7hheSAEuIMwzLUUGdET05NX/leU5wsH1UdJmytANBgrLv6CkNd03nnNsjE2om
X-Gm-Gg: AZFdTZfHoJsROQ8vf32cM/7oBOOltAUAehnMtSIeStc1qzgq+DL17tFBAzGcJHNkVRi
	dg/hTTQ5qIZqiaBB0mq4QNzK/hAqMQuEALYyU+aruzhIa6RZVWJCD4C4HHZTtzHu/zGc49904cf
	dSoLO5t/ox5hof6Jish0Chz240Oc9dDJbdO2e3mHazHIKcevnOpd19YQY7lx1q1Xuwn//jiDAM9
	mI8wigp8sqKjz1w5ixYq3E0JSn8tbPtAvZmSvXcUfYIIuCsjTc/I1LaEYycGhF+OQOKFhd6fQkm
	RJ8/TrGIDfKsgv6JRrR3IAT0j97TPAI8hPTazq1Tgq8oMmtDzajzKCWCbNE1ZAPRJhRQX0xbWpD
	Y3dcQtWqYndoV6xehm2QYnuTeyMBt34hW0t3tdkdwN+P5y0u23OOOHabd8lenTkAyxUnqolRmOK
	2PbDYmAo8NLIrVCX98yBvZwRsjfDigNL/Abz1ohEAcwTic92y0j5LXNwhAPzzz3YmrCbemn2UIs
	QXQOrCoA7TyLbCVHVm9UZrLR1kMg181qhLNzPTS1QVm3oPX/Sq9cXNaHRiJ9lNklrT/My+qRtuI
	aLBLxqt4MgS4Yb2YIHNN3xD29iWVR3FbnQ==
X-Received: by 2002:a05:622a:120b:b0:55d:2c25:9c79 with SMTP id d75a77b69052e-55e38d66680mr93566871cf.50.1796506326932;
        Sat, 05 Dec 2026 13:32:06 -0800 (PST)
Received: from [172.17.0.2] (ec2-52-200-10-122.compute-1.amazonaws.com. [52.200.10.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05633dfsm53045976d6.11.2026.12.05.13.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:32:06 -0800 (PST)
Message-ID: <6b1482d6.c817e769.1daf16.7dce@mx.google.com>
Date: Sat, 05 Dec 2026 13:32:06 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2019770751584358078=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, rolandschober1968@gmail.com
Subject: RE: monitor: Decode Periodic Advertising with Responses
In-Reply-To: <20261120063856.16585-2-rolandschober1968@gmail.com>
References: <20261120063856.16585-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2019770751584358078==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       monitor: Decode Periodic Advertising with Responses
   Pull Request: https://github.com/bluez/bluez/pull/2855
   Created:      2026-11-20 13:58:18+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============2019770751584358078==--
