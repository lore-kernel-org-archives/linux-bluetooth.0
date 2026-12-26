Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308938;
	b=qo7/O8ZVA3C9IrEoHPqVZwrOM7EHZbINYK6e0+5cVkO04u1fu0XFPJO5IRxCOsUmBOi6
	 p9FR0o6GB6b2bm1tlm3D0K2CsqgmoCNFhZaWAu9TKNkPJ8rObjVMIyM0v44Y16mzPneE6
	 JlPJQS5AB6TTXs5qP1kHMZxleDv97kfaEB8aqZL2y/uzeuugXkLU8wn+X2RkvxRNvAHt5
	 qgc7sCvUpqLWk1JpSbwj3D92Eu6sddbjXPYHj6tFWrqi9BgVsywaNAQqDbVGra2gUQ/uJ
	 iD5EkcYXPYAM4vazw5yajFEiG/OQeKRYnxpk2tkekwQP6NwTNONI19JRCMu3rzhwgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=5ZPmQ8w2YEV6o6Jp0ZpZzySt/c7tQDQlWmZOVdxR79k=;
	b=cjaR6lMLJ0Zo0q6dHkc7ry+JEBHnMKjUhF9LBy/ldJJ01Ct8sGVC4p6KTwsXYTJFunDV
	 ObnsHDHxdx7Lqf/JWMiBqIx97dHDjG7FZ+7jCKOSSobwBHCk5fDws7REj4UQVK1e558jJ
	 koLmwTeIiYByrhPRaeM9NoQZwd/+F393n3of6fEjn4QANmds0macuc/OAyar9JFg+COfk
	 dZBM+/x6gxkNYl4/ehTcy66eUXrtIV9qlCnPDVy9g0zRHjse9f6KENwt6Q0+XjhC0UdX+
	 2GY0k5ywQJlKaOrmreqeltMRSjgOmEE5mnZQ8NesTTX634jvBhEKPp6MJYQX2ZayVog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvcjWtiV;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB33D606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 18:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB33D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvcjWtiV
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38adbe81e8dso5177085eec.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 10:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308937; x=1798913737; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5ZPmQ8w2YEV6o6Jp0ZpZzySt/c7tQDQlWmZOVdxR79k=;
        b=SvcjWtiVMWthsLJFSvasjfyWVWH16a03s4yKNJ8wH8xNUelzszcwyW0nb+HuGpxo0a
         92gzP7MVBSsh5stv2u557IJQ68yaPLQQMYoRtPhhNxCluNWa8LfA2l/MSWuKF4HtnlS/
         qxlKW4OyP/X7crhyQIGkwqkRZas0OmTJJBGq5ZaQYsdLpHzfluVQ9A4CBiJxnpRMw6nS
         +At2d0Op3AgPtPMKFNwBjprjavuH19kF5PLV+TNTcrSvQIeuH2uhVhr205LvwXDaZGuS
         bbp08Vfei9UWwAwFw3R1LHI04sOAmBxUELJ33M1lhSAHWE/unoMYg1c9MVxunUMoVYAC
         NtFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308937; x=1798913737;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5ZPmQ8w2YEV6o6Jp0ZpZzySt/c7tQDQlWmZOVdxR79k=;
        b=cwTw5QzMezOGM9gEl4cpvYieTpOIyBscXCGZk7Or4+z8e2E+qdPl5PAGFbazqCeNSd
         VzR6CnwziqNK0j5ydyWqJR+vkzOuYgySi/5szlm8jsFQexAAlYkc3o5G1CzU1FkUUO6r
         /TtF9XZjwkTb9DkxshdLNj7BcbPdiV0GXhJsqLmWkSNFIAsHRzGvJzmmTWl7NAUwhsV6
         NEZA/2cni5uzviuzhloHHuxJyB9eNi4ToYh29E1ERUF4yKthlWiP3KxNRp248GeuMq2E
         UGM1n+eNs+parBJIIyvkuNiuhM0WZ9J1vl8glNApNvaRj6umy9SjJzcYxXI5D5UbDsjt
         YuCw==
X-Gm-Message-State: AB4q+uEfTZlZYYwA+byzeW72kq9TSYH4n3giRQPJnW3TVkyINyTMjRnj
	FWPCtuS6wesbJU5zV+I74sy7pQFMOpE9KMdpZ5/itdMPqnA6rLqKKS/6s5/GKahq
X-Gm-Gg: AZFdTZeDLnUDZLtYTrgpy83+Fy+be0WABjKOK4oUIlOzTkw/y+fSATsYUKUj4otQ1gN
	GXJSLU3d6u+2by25G+3Rl+x1r05dee63mAsuz3eq+T5U7pcc1xe/BXevFTx9vSAQLgSR+ZGRnlh
	gii16vZWu46FAb86F57R8UGlH9viA7a2raxBmbL+JzOAstQ5dFqC+BkDQbgtXzpKJf8sr5Vyi7I
	bI2u+B/I+tSG2eeZGCDevvligXUpp5/ZZLn9v/1/jnB/6RzYLgZ1TOrT5Bh/b4u+8jbeUk4gRxS
	+sKJBUTTbB7gC0YjingjiL7z3eJoKI3RwKavId8OfhYIQYuNap8YabiSiYefNSrx5vZUx7Cmr4O
	9DKQA6yip7HwYP51f0WSHSeefzfVpgQE+YEYVGJldySMgfyVMCBUpzeGFLuQgvq5cwr+THlXRM5
	9PDoUgP6d3nUJzLJN+4rGpL28HOZjPdeDz85OX8WQTbC1Nk0iKhI+EFvDhYdg2pbCDyheb+T2Qu
	7sA5wT9VImkyfcLnGgwR6fppZmsDsZuIAY/epTj52JYgz9nLNcgmTb7FN8AC3NTLhqKMIAb4dVj
	rGixJzA=
X-Received: by 2002:a05:7300:80d6:b0:387:43db:4d6 with SMTP id 5a478bee46e88-38b18345ef5mr24465348eec.5.1798308932200;
        Sat, 26 Dec 2026 10:15:32 -0800 (PST)
Received: from [172.17.0.2] ([20.169.76.177])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm88023978eec.24.2026.12.26.10.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:15:31 -0800 (PST)
Message-ID: <6b300443.4e338e4d.35c78d.8503@mx.google.com>
Date: Sat, 26 Dec 2026 10:15:31 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2258515594140662668=="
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
To: linux-bluetooth@vger.kernel.org, nolan@i2labs.ca
Subject: RE: Fix HID connections refused with "setup in progress"
In-Reply-To: <20261211152520.12191-2-nolan@i2labs.ca>
References: <20261211152520.12191-2-nolan@i2labs.ca>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2258515594140662668==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       Fix HID connections refused with "setup in progress"
   Pull Request: https://github.com/bluez/bluez/pull/3031
   Created:      2026-12-11 16:32:00+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============2258515594140662668==--
