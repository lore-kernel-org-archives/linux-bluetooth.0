Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139981;
	b=Atnd2ljmmYDiHkWTlC+TNPehJpmFqBzxij7psiWuKF6Os0/yiscm4cENyCeyqLlejMec
	 /7jHG4Qx7CPmXdr2Or24vYRbyBih09X3my0dw5Tl1oMHa+c9Ldn+7V+o8VeQDPH+ojjgx
	 wVAHu79TW4ucfNyGzFxPg4n03YOl0Eiej16En8UVjtZJwyy2qpTbXqoDUr4Bt56J0R2OO
	 PHWQHkvCLzwVr4IPtPy3hZJO5kfilwjudFmHkuwHwICNXN3Iyu0jTl7zJ85sgntgGIsSt
	 O7Ks2NmHT/YCHdHG0tKseEVIQ6JaalR31+xLPNzXjVhUseMEUA/R+niTF6alokvIuZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date:Message-ID;
	bh=bnIX3BzbSZa2dNb84v4rVb9F7i/HJdRQarocEj/0K/A=;
	b=jAgG2Yp1sZgZCXuhcOV/zlKcw8bq5t1b28WMNPpF/OZXQ9AqVZ/Yfae0oNaA5+NSXwfd
	 0XJkYqZ5tvwqMCG26Ngm7NdILheejKkkOJauduoR1QJp1APdfZJ983vakHrkU2gDMG619
	 ItvGje0IxnnzdJbsIz9K9RfoVn33ReddFZGY7UujFjpnhuTQDVV6n1GYnalXt52NGu/Yf
	 fHdOoMQFmyL8oHkKXQTlq+6qhZsAS8+CBlmeFy9CGIiOjxNzWrE/mG4gcYy5x8rrblWZf
	 KqltHJNQCbpJZ0S9Ru6lhoDIjoohisdRWglKD+6wgNIMJfF0+t/XdAXfg6u7ts2KrdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKir0yMG;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F598606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 05:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F598606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKir0yMG
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f4b1592265so3476105ad.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 21:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797139980; x=1797744780; darn=vger.kernel.org;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bnIX3BzbSZa2dNb84v4rVb9F7i/HJdRQarocEj/0K/A=;
        b=YKir0yMG3+0kYjO5sUVDw6SaC3ov4KBSvXV/7jXZUzzaqzJDGq6ec4tYO83Q19X5E/
         NDQqfjYlwiHqGG+C+nOEzoMmgNXpXyqlzL4OAblTmIPQ/pXYW9463vAUQj+gZRSNexPC
         ppK+0xuYm98tDrVcng+hsWxQ+yE+82M+dCF1SU2qwYvAdN+f7cvH++pKwjHGRw+HtMYu
         pRQZjaa4auSNWCgqyUcVX1SOV+SbZOpV/0urVOa9OCRCW9Dno0VOAeIjipOadVp6OBeL
         jWlkBcFPtfWT+sTIqaF1+kDDs8l55H+T+d0/efH0GSo4IJhQDuFid/CscB8KX1neWp9s
         d86Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797139980; x=1797744780;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bnIX3BzbSZa2dNb84v4rVb9F7i/HJdRQarocEj/0K/A=;
        b=SXXr+3vyETa2GzQbCW8maO1EO+ymianzUe0ohlrSROIL2eCrh7WGVOEgYTLwdRrob4
         Xt0ehmo0R/4E69yJ/1Hi0kraXBAxOIPObPO7em6NQl4xd+21qqLwfqWoZ6T8t94REteF
         Nz5Z1miHPyYUMmiIwAOua934k6cB1Lmjkvtr0VBC627VJD0zUqLCw2bwRfdIhw0k0Yf8
         Li7KO/KPftb53bQTZVe6RjaNYwRwBJqeXCRronmq0+lZq6RKmZERrztq40SJVwpxw7oZ
         ZMuwVg5eGyx3WFw1kyg/QNQFxsxgm2WToqiXfmEkufoHC8/u6GSOmcHeLaSaIBe+AZTe
         jasg==
X-Gm-Message-State: AB4q+uGsXi9up4TBhOEoTDP1otJX8j2dPjDRZ97bNlHyUnib5ilt/gWo
	qDp+0Z1zpp8koAW3VF+kb+aqS0WCG4fuBm9ZqOdPqRLYI2bA0pwcu0137zWn2KEN
X-Gm-Gg: AZFdTZd3NRQPCIDPn9QQZz0gUZwMnNVuXNB5aVdVBoaxRRBjcKEnDD1kXyrJTYqEc2t
	xYmwAKqm+d1hR9KDByy+jpU8qdAC/7IawZHwmfzgXy2c0UBcEFKBMo6d2yyLlFmzvQ1fn70yh+o
	kZoddygYc+tCN8cRNgL3dk00zXL4FChLIixRNo9ojHbcGlR/j8DFBUnPaH8eSxPtc5keophgUCj
	uo6tpnr2btuVQ5T/qeY6L/QOyKeAjcPfjKwopYrYZx0RNZMqfK7eaVefZuOeJHloTg6YhaL/KGJ
	8uMrlaa04JovTR0BInNXWIsxl2qnC2RD9wvO6PfsghitEN00DZe/R/swtbw+Lgk0bhqkqzZ7rso
	UguylJmzSKhkw3B1w5gu7B3StEYFh5bbYnAWqA0XJFyBrHLJzNOhJkIJIbGxPVgPjzqnhJu+UIR
	P6YS/APU7YcN9Zs1+Z/6vV8Waw8VZRpyp2FtkP8Z1sJ1F5Bo4EPhKTGzLYUNdjFoof07lKODShO
	GattrJofkJO638U75BEi1LNDGMzrY2isQ5qZEEhuej2moIWdoUtF1c8JlfAD+TORAWFpBOnydjs
	WLEbgAKmccMAYYH6bt72fDn8GlNS/+0+c+8ipYkJoOzhM1M=
X-Received: by 2002:a17:903:3c67:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f49f544f80mr24452935ad.34.1797139980151;
        Sat, 12 Dec 2026 21:33:00 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b4b05sm12658815ad.37.2026.12.12.21.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:32:59 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 syzbot+0adf2aef8ca78b84c4df@syzkaller.appspotmail.com,
 syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH v3] Bluetooth: RFCOMM: release session socket outside lock
In-Reply-To: <179699506306.37408.698730296113658077@gmail.com>
References: <179699506306.37408.698730296113658077@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 13:32:52 +0800
Message-ID: <179713997279.30448.2909577341524096925@gmail.com>

Hi,

Sashiko pointed out a new issue, which makes the problem look more complicated than I originally expected. This is a three-lock deadlock, while I originally treated it as a two-lock problem.

It may require somewhat larger changes. In any case, I will submit v4.
