Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338436;
	b=wdBXiwjRDxB3/J7XHMWJp15IhFadVwB+Fl4thkpWpw0iKoJnsS1Y0V/juJQ+wzbygKhr
	 h9Rx7a0CjFV63YmG/M0aECqESzLGJUsimrj1mcDP9/QsAlLFnxc270UGr9PSGNutd9Ouf
	 eKNqk+qjSurJEKglsUr+ed/Ghh7hHDampVzGJBCHvFbzGp8Lm+x52XqCwyOu/MWNM1oP2
	 XArqJc4w0/OJTE+c+KiDt8XPC3mA2fPyGbGytnvpagaNzsYViU8fAhw1j7A3JFoKvu3Pu
	 Dk88u3wzC4Vp+JoTQcYqLu9e0ilpWSNqdsWLRO0XUF7+fzyczwmD+/44n+ZihwQ+nwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QQ3PkzUByREdzxl0R+BIrd9iV0wcazLBlnEeUDrotlk=;
	b=SOHvAELrFLGviHtzYtvKWwUpG1msiQDLgLv/AjUwQXIxGT3kP9NB2JUZ5Q9ruYOvnzdv
	 ztIG39Dr/ABU5T+6nm9eQhn4kfh9FGgILUFtT2UMV5NgQARff2wJjsAUTX0+64BaiQ8x3
	 ScMdj82/vWQ4gNcaqFeXFkG164Te7Fctn5Y5gCS5/V2Ff9XI7tKbVXcgtlL2kYMk7x8IN
	 bwDQIEH2sfkV5bOXdIAcdKCpNce06X/1pnb7IqJIspaY26m4a5BRD41k3WXolU1m8A9B7
	 lXZggULNXlaKRJ9G2FL/qdJGoWXmJHOvWbaKxbVXFZHe+JiQJTKc/aGGBTYtmobGhgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=N7SVGnx3;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B577E606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 12:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B577E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=N7SVGnx3
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso6628645e9.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 04:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1797338434; x=1797943234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QQ3PkzUByREdzxl0R+BIrd9iV0wcazLBlnEeUDrotlk=;
        b=N7SVGnx3y7WZnU1KxPnOrGIKMrsKW/KqihfN9WZeOyqp4RDsE/TpuO/1tsojvKFkZs
         o+7CsBQK5JQN1FxceDrPKIpa037uAPvJU25gaO+WNwZQysaw/2Zqn464PeNbZXLQHVr2
         vHnhi2JP2cbFDCYsJLSeakjKvtN/SQTcHhaaU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338434; x=1797943234;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQ3PkzUByREdzxl0R+BIrd9iV0wcazLBlnEeUDrotlk=;
        b=KZQaf44sPVoqJIi4Addm3pDMOcbNMnD2p5H89vNT4clLL6JgysPHicN534C4n772nY
         yLutb3eK8WVTlovN86Xl3RBwFzFSvfuxzI/hwwQSV+LBn2wK7d8EKCPWE6cB0LgXN9n6
         tjpOYGK8+Oj1I/NK22IpD6IiLx7keYB9+gSefZyKTEDA4MAPHdrhgUb9d4c1hvRnBjDy
         sxGWmM9HYUHOUuPS17bIEfczUm10wMVJ7Af7j3bCIsVGSPbAWxGKpWDM/OU/9x0WnITi
         Xjm9ApAz9FpPJdDphI1TskSG2khQDfLra4I8BK9UoThqx7aRc5rzsDAT3sKD5RjqC4LG
         7gFQ==
X-Gm-Message-State: AB4q+uFWTut4hz5tEmbILo1gY4rNt8AjetdJQ61rocmXQWPyqUwdo551
	osFdsVi2Ye+mIihsnvOrrFtJeP6fvPkE6glPWD7Op8WrmGMCJ9FbB0DJ3nC3gkjdAJVXwZOZ5NQ
	dwGAbQ2Y=
X-Gm-Gg: AZFdTZfdvRsDvbQY4xv4B4V/Biblx+MhOD0i+tO0noezjPSDYIrXaT2Jb5ltqBW0Lfy
	dFphTSqLr3dUINC5ZkvsKg1Hy/gQ0Ow9u9OB6DyrHCIzl+JzYaJksb6cU/O3FCQP6ox7s04j8zS
	FnIhgFJHzFCjunc/sBhtetL7hfSk9lv/YqdSMDoQ/BjX0BzMakNJ4JGq5PMgsmwYl5JMTcivjOs
	H/xRBJJ03FXlhPqlDtTIdF1eZ22ltc0ylIj7eHz2PlRZn/YeCj9Alh6O1YiQEuVVhXnDdvZEFn8
	WT2koMTZV7dxkfFvnwIi+25crzT4bmlSH1wCUWsZh2xvhC/A+Z/m87BfNNCT+G12dlIaPKiWz8E
	fds7dVgSi/u9DeDl/lNr5+0fg8yt8sXq7Jh5nringNMWtl8SefCznd85Egz67FUg92o2upqiuut
	3Z3kawwVDXZiYBJRmCxCRkpTehuY5hddj2IQmdGn/dwPQ0owQQEHj8Bmvc1ruenjuyuol2Zl1/K
	4tRL+ocrdw9hGiJvIVtB3FoUUMmmzloj9sVAAKdia57/EarI6VFnRsoKFr9kbYUakdVb9ZoBMHa
	Ki8grGa3SjsAYds8LF0gsQPhC7u4uwa2vQt/Bp41s9VU40v7C2yXNWaoLmonlnuDJaS6uGc=
X-Received: by 2002:a05:600c:350f:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bc36891fabmr174592805e9.23.1797338433789;
        Tue, 15 Dec 2026 04:40:33 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:f248:137d:fc70:1c03])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm66186435e9.2.2026.12.15.04.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:40:33 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Subject: [PATCH RESEND] Bluetooth: lib: Map Connection Failed to be Established to ETIMEDOUT
Date: Tue, 15 Dec 2026 13:40:16 +0100
Message-ID: <20261215124016.2361638-1-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Connection Failed to be Established / Synchronization Timeout (0x3e) is
not handled by bt_to_errno() so it is reported to userspace as ENOSYS.

It is the error the controller uses when the first packets of an LE
connection or CIS are not received, and when it cannot synchronize to
a periodic advertising train or BIG in time, i.e. a timeout, so map it
to ETIMEDOUT like Connection Timeout (0x08).

This changes what userspace sees: connect() on an L2CAP LE or ISO (CIS)
socket that fails with 0x3e now reports ETIMEDOUT instead of ENOSYS.
BlueZ iso-tester "ISO Connect - Reject" expects ENOSYS for this case
and needs "iso-tester: Accept ETIMEDOUT for Connection Failed to be
Established" to pass.

Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
---
 net/bluetooth/lib.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/bluetooth/lib.c b/net/bluetooth/lib.c
index cea21a4c49a0..0f84c397891a 100644
--- a/net/bluetooth/lib.c
+++ b/net/bluetooth/lib.c
@@ -89,6 +89,7 @@ int bt_to_errno(__u16 code)
 		return ENOMEM;
 
 	case 0x08:
+	case 0x3e:
 		return ETIMEDOUT;
 
 	case 0x09:

base-commit: b8897792d795f804fd2ae4ebda050aa26ea99485
-- 
2.43.0

