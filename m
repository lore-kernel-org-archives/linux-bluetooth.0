Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827663;
	b=oKKOLVG0xyDYvFCHJt0JO774w3wBfrJqagvLuCTgBsZ7VPNWxlDVxHapW43IOx/PJS7t
	 Ke9YzCqKyV/LYC25OV3z/HRgDRE85RyXuxanJl1VzdxvenvODqM2lHVGA7w/14TAZ4hkR
	 ET5AM90346cPibLX8FFxBGOzIqBweAHVY6GNqwXMPUPH6T1o80UVJMuMBqGClume3AFlS
	 /crnhDy0BLVd7swDadirYGTKijV1JnC4KjwvtrziPWnESZVPVS7MiC3vJ2rLsKKwaSNIE
	 B+80R+rxq0HDxUn/UvdgmxVy5hoMSkwNxclRgGOclRBNRPhN6Jlprz98VnHnbs16Ybg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=gUSMaoFGPy2aBDYDZKphpHDVUeOiQb5OIQDK/kpER4A=;
	b=EjIBArlk3QK8Tp238LHOXp9MAB0k2Gh3XsCVH455g8IhIRVbEaGVplfQ0ZY7Jzqd37oR
	 lY0Qmnc0e937ANddakXzOGy4wiXeIqWE5sUvuuAv7cCVIQCeFa8yTch4cD8oICqwy+Vw3
	 NllRCACLN3yffFiTDjgjFcPh8p+Hsmb39+td7154+CSJex7lIYFSUZxB68AmI5kVD+YOK
	 ERvIvCk+afCUcoCVajD73FnQMVawhRvwkGoFtN2EVszBdHRsCifmY48RjeGMKeIxHqS07
	 kWnJ3HgUxEqTqYhgK/xz3960BQzJUyJIPCXQ1FQDAnOgJDH//J+5Fo9L9UlYYGdjzMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nd8kSyEr;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39358606A6AF
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 18:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39358606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nd8kSyEr
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-868a75292c3so92196a34.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 01 Jan 2027 10:21:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827662; x=1799432462; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gUSMaoFGPy2aBDYDZKphpHDVUeOiQb5OIQDK/kpER4A=;
        b=Nd8kSyErrgpagGzNTglcj4jAs59mA8IIn5Gwczlql9mkRbwSdXqVa2KeZfN3FC0fyB
         b+1GKLAaZqOsXfeLWHm4ZTONdBDyenW4dInJmMSuzwJ05FsWg9DM6ldmP4u8EP1Sivfn
         3EmBLzxwTnNAtCvi0bw0nf2bnLZXIZBkKCma0T9mA2A2h0B1QkKmST/GSqqRlsLKb7gP
         I+xlnNothUHr1cCEygWSgZ7RHoN9dAY9kyeDp8usRm3t/30j+jzgjNkE5PO1Tq8bYXWk
         UoeDRgWp5feQcUjpeVSl8DLSJGCi03uNe70+ZM90lU34MJVGm1PCJePVANQF3zvd6ksa
         nd9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827662; x=1799432462;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gUSMaoFGPy2aBDYDZKphpHDVUeOiQb5OIQDK/kpER4A=;
        b=Z6+siiWHmYmVVoM2GzjX07k6EsVzAnsYhWkaEV9xU6AmXnvnekBEGrQ2AALmF5/WZB
         CzRoEqHIq2f0V+l0IdvWDwD1J1hef7THSmvJPz74dV3kQm8aaUQGjHiM8gLjSxCM4vAu
         w59fYoLgLDBfzSXnjfoYTaKti4MHE0NVuUEiE/HDkTDB7RZt3vHXxxahboxmQle+zENQ
         13MbWb4wCAtF5GuuRfUWAYII3FzcRRN4bTCcSXAgsGWF3rTwB1ldg4LxH8fPn6OgBr6E
         AUVudPboHCTN+OQCDORw9w3OBQNh7xo7X4DHurzD//mUc7MclOlZhunW4MY6O9bVmq4R
         0Srg==
X-Gm-Message-State: AB4q+uGBFAXgn+kjYdARgYaSyakp7ZTIsHei4BRbEbBxa/4X3t7mPFW2
	KlC1SOlLzyRZUgm2iNdfxl24BUif6oDWIKdabA6Ruky7DJTbZDKssirTtDbE1w==
X-Gm-Gg: AZFdTZedS8WoGn5NTQY2HLvi0O2r+BXJFfxCF061gjYLBdOkXymRvaulT4067J6B1dH
	r3U6wmG1OR6oZo8Y51tlQk9qmOj7j1A3FxI9Zb4UlcQaQQrQ9ktqzCsf7f9uy8sYEvwfMtiURwA
	R0QbT82UIDNk4PjjcDHdlchwiRbTh4MjLSNnFWwESk9iRV/rJ3uQRd+KvaSHgdJwyMKLMdgynEv
	BJ8doARBx8ybi78PYeRf5rd5KXglr+Ye/GWJz84nycBKeZeeNBLL3jVBJCKnF9m6Ygke/YILNAI
	n1k85DWa5xMILgxCxof5z7lvurPE+saGLlaMkJodNKtyuC7WJJlzHphdHbDkhFtY5EK0azfN0cQ
	4ifJi6B01vHqEVpKc8aBPlkvNykcCbGbXG9YVQ4V779Ly8Z06ZwzvlYidPbfLgkn4GkTuVNy3LD
	dcKYSi0qwa6CjrLAfusccJ1GdfeyIJi+yx/CBZi7FKLtjcU5GoZEV2qG29R6raFPIHhafzQbU+q
	qSz6k6lf9z4uVU+gQ0B6mAb67VrxqwHchwfA0/jSBtC1q1F102Rf92DvEMrD95cYSk48r/5GbyR
	O74K6q0=
X-Received: by 2002:a05:6830:680e:b0:868:8a66:7e87 with SMTP id 46e09a7af769-8688a6684bdmr6209026a34.16.1798827662051;
        Fri, 01 Jan 2027 10:21:02 -0800 (PST)
Received: from [172.17.0.2] ([20.98.23.167])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm27412022a34.16.2027.01.01.10.21.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:21:01 -0800 (PST)
Message-ID: <6b37ee8d.9f652b80.ea545.f98f@mx.google.com>
Date: Fri, 01 Jan 2027 10:21:01 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7561778225880009078=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: [BlueZ,v1] emulator: Fix use-after-free when a btvirt timeout removes itself
In-Reply-To: <20261217172201.818683-1-luiz.dentz@gmail.com>
References: <20261217172201.818683-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7561778225880009078==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v1] emulator: Fix use-after-free when a btvirt timeout removes itself
   Pull Request: https://github.com/bluez/bluez/pull/3065
   Created:      2026-12-17 18:11:03+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============7561778225880009078==--
