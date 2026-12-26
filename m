Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308936;
	b=JqpYzQbqs4ZIivGze7H7z/QijBalZAZVng/c/5+cbcrdG+9i4x0IDsRCZFmUWq+9nNP+
	 nsIeCMkZuRGHx/hraJsUnrxEo08di1gZzVif297x1Ut0Ls1rS7MBZAiLOlHIMPKJeTaYX
	 9oKL356uiocB+2nwJ6LgdT82oK9jk6BD4xc/siwyLf59f5HUJHvh0qSKisMIbPD+cJOw5
	 YL1q1FGQiAPIWYmJYB7u1YpE6Y2FicuWe47Y59iOiSPI4/0hQWNm7Eb8H8B5/zb0Xc8Vf
	 zJINNqJu+1weIA4IazJbYo7+8IQ+GR2Ng7jro4SL3ehTLIwFr2H5uvEt0ClWJqbTB9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=zYjrdpQ1qjpX2nG4IhPOZnTAmyp7YDg9DnhloiOeq58=;
	b=avo/S2n30E+f1AXbXKobZDzeOPeAirZf4Sq9EPgwofN/mR+bBETrnM3CziIjls1gs0Lm
	 2Q3RqWAR+mCs1jqRsAJcEzA9UIN6+4wNS/6WSMSoyyusp4Aovf9nxoUXeTgIGb2JPOeZs
	 ynweZTvJ0AddlEsEdAMePBnEhm2ytWUfCWURQymcj1A4wRJw/1zWF9NBSmypATARAV+mB
	 YkuyOocC5JlESI6ZQEENnlOi9ZZPR1MyfjYBP9OevEvFn9Fh7oh5OYHxe1lGHyW3xK9u3
	 Fy8RlwIpiyK932/RZrGLA1l2TFSGjjFYxNcIQIaatxY9GH8t52T4/XeBPKU/QsHuT3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7aGbhKK;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B4F606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 18:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7aGbhKK
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab58f2d41so9764637eec.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 10:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308935; x=1798913735; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zYjrdpQ1qjpX2nG4IhPOZnTAmyp7YDg9DnhloiOeq58=;
        b=D7aGbhKK9gEuGgn3XMpWukpgl/y1joz5sk7XVuCY417MinnMfMtQjj/u1arAiyW0Ug
         bff8u+OB8xLBAG9BB36Vpo2F1z30Uqu/u60FaE4ou3hnz4NoSPiHIrF7ho3F0nDUvyvI
         aDqY7d6nahFjwzDyBXbBftyIh5WrVhzZSfG+1JB9Mwv3QKgXG4qZiS6uk0ne2NiKcws0
         LJhsJcghd1cv7dW6pn5JkS07RodkkerrkPFXGDVjtWZ+Ng1eGm3QhkPUKxY6j+VCisvH
         6dR9wxLyBXe4zcy/z/Ek90ilWAll7B3uv0Vf44VylUf7nLxGA69XeAqksrJpfQvXqMCz
         qnWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308935; x=1798913735;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zYjrdpQ1qjpX2nG4IhPOZnTAmyp7YDg9DnhloiOeq58=;
        b=CN/vHNRfsxvhqIjCNkGNTziumHuhKL1x+30LpYm05DN6vv3PwwzjtSuvPlqJd9fyne
         IvvENO0C1Pb6zTa5LTUemL6o/rgUzq5Rqfu7EGLXYB5rWnPJopIAJ90Ss1md2D9ZUUHC
         52qItTUEbB4dvQktB89QxJYgEP0sKqvJJZTWOOujPe3GTiSpOnK8GRrG++VrauR/iGCX
         kzUThhEovjK2PBZFUi+XmX7hTNrHK3KCa9bAc6g16gYBdsvdkHhWO5XQ449gDPfohRRd
         DKiKBZxlhxv40Yx+X+GQUy1O1xAKqUB23xBOXpdge9RsLiWfWNXS7fixWbJIt6igW/bN
         QYVA==
X-Gm-Message-State: AB4q+uF89rb4z/SzBbi6VwzV9hg0uTi64v8RXXLGTQFdJ+Apo7ns4PLw
	umGhYiPQYnXLY7y/ceWvH8ShPCcf40sGmrOQraPEJ2vDm1r/XkTrkxWSa03h/ZhQ
X-Gm-Gg: AZFdTZfbUG8brRbAWjgOPyNpZkp7RFAys23h9PtSZRygIJr/x70Kgb1qM/iGD/8aeCl
	7NT3NzshexkRbAL8YA1K94IhCbic3QV1rfTpKGCweFYuQPAI/KlNUskfsRAa2CnX+JAlZ888rnC
	9gTSX27fo+LLl4lq4TKeV9FgdviqBWbPokBm9htQ0c9o8iadkbsfwYV5gyDbVpMfsCQA+v5TlcV
	rRT9D6EcphUrxJcy7oltyonDQww0DQ/yDYSRy2DTj9KnOrrGs7RZkcMnrBr4hq5UQxxzN07qXax
	wPp1899sDdJTAegcQwnfq+GbEjT7qI+te4C5/9+8SSrC6Zphbr1xDOkkC8hP1NfHSjEWYt6GKz9
	b0pwMepBt3vYELo8yDK0LGoOWZEfV9GmG3X4PuOPOM3aVtG7hEVel1qTPPgCeIwZVhTq8yxm1A8
	ZeuDH1KAcAu5pZc6vw7uJoRGSoBU/Ox19+ATuwHu22tNk3v3kMf2T2waFyPnR8XCB94inJVLzrP
	IF/wSYKwRItxKKqmmEhGBWP7VukK0NcEo2I5VUGCCNvZJOb1WSm5sHdHhbkxisV+KdFR6aLi18V
	EpP5ywAi
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr24215979eec.8.1798308934516;
        Sat, 26 Dec 2026 10:15:34 -0800 (PST)
Received: from [172.17.0.2] ([20.169.76.177])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm12961503eec.21.2026.12.26.10.15.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:15:34 -0800 (PST)
Message-ID: <6b300446.32522e37.a9a05.5020@mx.google.com>
Date: Sat, 26 Dec 2026 10:15:34 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4369703595001913376=="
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
To: linux-bluetooth@vger.kernel.org, cochcoder@proton.me
Subject: RE: [RFC,BlueZ] profiles/audio: Request ASHA connection parameters at attach
In-Reply-To: <20261211062837.22768-1-cochcoder@proton.me>
References: <20261211062837.22768-1-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4369703595001913376==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [RFC,BlueZ] profiles/audio: Request ASHA connection parameters at attach
   Pull Request: https://github.com/bluez/bluez/pull/3029
   Created:      2026-12-11 16:31:51+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============4369703595001913376==--
