Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495095;
	b=A0IvATbJ9NRHj7cG+U3oYTvXE/8Yad410+Ol6NMxU2kbm5LHia24BlK6JEE/Kj73l904
	 +D4XI3bHkaSKCAd6qeNw/EdENaDdIQbK0nvgPXZ2+zoo3RboIbFStwbd2uPA/RQCOfPco
	 SwC8EG6dXVVc64A30degWVn420jLlbtlKbatKVohne1oHtYEmPkOUyzsBt0KKoDr/n36S
	 LUH9WDc37gTnaf1WvGIyAHOvB83JC8arfz3HG9PdrF7lH0RH80dfi5LYwwwb0gQa9HF5Q
	 6JZumsHp41Wa0BP2nVJ7yUQLxXcoWhlDXLjUGGuFnKcwI6HoclN15ZfK705925get6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Wk5pZGOCQAdKc9ZmIWcd+XrNefdgzNH2xTtkKnJNz0s=;
	b=ZW1TgJ3hHSJ31zpd9SD2e3xLEMVY/BSoR4LuO0sEl/2MgZGnzyEdx4XiO/60Hs0ALS+o
	 2hSLaY8cFuobGw2h+B7F/hMrk7bOxJPpSGAfc5bKB4Qbn6rLrOnMTFfWEzTRbjSa0de7O
	 /Ahz+2XKncfES4nWf/R7UNi98P6Qsj3Ix2MlU6XocizCerCa8WCXZgOFvzXWI3dS+Tx+H
	 A5SiovaKwyZ6ExZAeyY5sbP1gzZrt7bdL+CSLzRjDk1JLjXcvmChdFvfPAsaXBQbxXdzb
	 5wTh/Qwv41Vfzehw2jAEXv4YLs0E433G1KAlm0Zg2QNM0K2pjA3Zq115NSVLnJspSOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHanX120;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5888606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 21:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5888606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHanX120
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-70059e4dab6so2879834eaf.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 13:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798495094; x=1799099894; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Wk5pZGOCQAdKc9ZmIWcd+XrNefdgzNH2xTtkKnJNz0s=;
        b=bHanX120F0ppYXG/4vJSsM0++dsJ9g9k5IXdMcNVJ4c5APpoL0F/txBV/OBnG2bM3h
         uxfco8XLs3kJt/HGntqsadPhZKaHxxeA81nujYShbB1t0CHuvIfWDIoVEod4bcVTh6zA
         uJUUpDVbVmBmUcZUI9ozA0cH3CENwHbmB76l4zBYMITzJwD0w+rI2rj1zLMTdsqvCznm
         wKctVCOSwET6che3ZsPYFOCARuomktmU7NaMywvOjK6YmYw1aqxgLFwFSEz8TfTxcdO5
         WpbqBHVkFEK7pEg9lkvm/4izEbKomX6oi/wFXa/CH8FZMmELJb3uE22YIehj1n/6N8n8
         /FYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495094; x=1799099894;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wk5pZGOCQAdKc9ZmIWcd+XrNefdgzNH2xTtkKnJNz0s=;
        b=VXDkJFuUAnzbLY+LHTJvHS0lQk6TrpyIcinbihpLBMQo8mbGztqMhEZ8WRRcWMTpuV
         d1jQArI+Io2WZjuT5GSyhtuaxT3fsCq8nwZtfnNk/4Q5B59c0HYZJY6fPy5tLOSqDUbv
         0VfmBuAb41uE5ngwGdpYRF8dB0ocPQxy9sBqoSiU7NRLl2Jm1bo0JkE6gQVT7fL84S+8
         cobuyv68o+RFkVtM2jFolgaCqAaRhCvtgUQgS9V5sFZBQFWAimSCICHjiRrqYpKdZF7a
         65A0nxA9wb7fGbX0tdSUFtSIQhCWgUalF+m0y+wMEnsK1MTepSkst97Rjqdz6cbTSzWN
         BQwA==
X-Gm-Message-State: AB4q+uET8DZKOSaH4+S8L6Q8n0xQuaP7YaszEeskIGihvBjEwUjOQCMh
	O14yCZiSmitTUXSpSDAGe5ZwEss/M9iF85+D8P87In3IYofYSu1Zp1WI/fjFSDRY
X-Gm-Gg: AZFdTZeh2D+YRZSKIoaNhpn3/rOjr6CuaGppLy/kIy2SKXYnaHgPwSanYmHO4nZ1a0h
	KXCdQq39lRU+MuiG/M2kZ7L2w2neSfRru84e9WG5wgGsOEKXPMLgx4qVPU4KDOhJYAnBM1mQHEQ
	yGnjPiOTfdYsCHlv1uQSEySj3FONbvIaqt9UREwiMtWG7paQSkqpg2u7jI8Geh+OJrajH5ymcRf
	ljW3cjPmpSqt/Of+ekJ1Ygs3jGEsCn9azIHWsTyGIrJFR/CNw4as5pLjfz9F930+3SYHLMlGmE3
	NgQgW8YGKNuy/dmdsGo1JEhgqYLbx3nECOdYh5PwuGH13KWVKBHHEj0WsHJTnHBVJyRRShDeVNV
	bF+k90Ju9C/vQ63ChYkFjksN14fo0bdQVnHXR4rhyN3SzwaLAwhfb5d9CGrPhD0GGCL47r2kgMF
	noW4eQhB9CWTMCKnyG7tormeFuxKPr21FUbAfWDqFCwXbfJjdlN1uXcLxHQNXlk/jff1G1/qtYz
	bgTd5BssR2jCWDb5ylk7dRGDX1E1rDh589sEP+yBf7lRA+e5TDNn1ff0p3F2T69G12CXLPlkB+v
	C3XRiY5/CsQ=
X-Received: by 2002:a05:6820:c7c8:b0:727:90ac:bf2e with SMTP id 006d021491bc7-73ac8921f93mr12505835eaf.81.1798495093664;
        Mon, 28 Dec 2026 13:58:13 -0800 (PST)
Received: from [172.17.0.2] ([130.131.199.167])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm21448608eaf.7.2026.12.28.13.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:58:13 -0800 (PST)
Message-ID: <6b32db75.d72c1201.2d3c6c.4d52@mx.google.com>
Date: Mon, 28 Dec 2026 13:58:13 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2058889282320597002=="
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
To: linux-bluetooth@vger.kernel.org, august.hogbom@gmail.com
Subject: RE: [1/2] settings: Persist HoG Report Map in GATT cache
In-Reply-To: <20261228101426.343515-1-august.hogbom@gmail.com>
References: <20261228101426.343515-1-august.hogbom@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2058889282320597002==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255218/

---Test result---

Test Summary:
CheckPatch                    PASS      0.89 seconds
GitLint                       PASS      0.55 seconds
BuildEll                      PASS      16.17 seconds
BluezMake                     PASS      246.93 seconds
MakeCheck                     PASS      13.43 seconds
MakeDistcheck                 PASS      128.31 seconds
CheckValgrind                 PASS      312.33 seconds
CheckSmatch                   PASS      228.68 seconds
bluezmakeextell               PASS      79.63 seconds
TestFunctional                PASS      1612.39 seconds
IncrementalBuild              PASS      271.24 seconds
ScanBuild                     PASS      861.21 seconds



https://github.com/bluez/bluez/pull/3109

---
Regards,
Linux Bluetooth


--===============2058889282320597002==--
