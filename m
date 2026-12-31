Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731071;
	b=Nh7yFGcO8GRO950OPOfSOZR1nTvNCHstQnkHwklssIKlooY5qGOOIvj2lBZPltkndRHh
	 ey83wuQlSv4BVy9va5yJLfM3XlD2IO4CwL/LNpSBT18l/Ok+oVcvGgqSjem3T16vHgjvf
	 oyeP5mVjrq+0uNrGdEdReRw7KvApik9rszGc1GPNUaQI0+bHHXsfvddNPjz+qQf/xEVt/
	 HE57kEv2uR11jQUhqOdWoppheFsZxO0vB2zKMnZZhOxgCQ+JI5idGyEQefAeG9Yf6tSuq
	 O3xhq5MOLxLHsoCFcKm/snjhC4Td13fYpq5Bh5xW+JxdbLR8IILXKzDQeTjrsJG0E5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731071;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=rmVRYmDXvE/szj795GirWDxLa0MQMBtP2VGTN41wB7c=;
	b=SquGRNMYltpjU8JTU3JaDkLHCbTGUeRyjQD/pNcO5DTRNNqAoJhJpLkAR/JD2gjij7ny
	 4HXYcaIEVqgZsbnD2NmEYyHV8mXVMURNEgc6R3C8BNa3nleW8Inv6Ft7iz6zpRc6W9Hv3
	 kDZmAYYAXGFPVgl1t5eBg75UQSZ/dxZKlRzjKzi/dHJaNghyMh/hegecnQDLoKoOf5qVi
	 PScNux/3bXdemTlb2hPaJLWoIvc1Bs0FxoFSvG9FuzFH5/wFlruSnfsvuCblvqP4ImEKU
	 oO3Kg9GWLXjL1FosijzahGLRYyL9LQtioMf5fiCdm4HoRRLD7HahpdXJwZ4KNQ0F0WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=fwxa02f0;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19038606A685
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 15:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19038606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=fwxa02f0
DKIM2-Signature:  i=1; m=1; t=1798731067;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWJsdWV0b290aEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:R6krZcam6NDAWbX7L/ZCVgjtZIJn
   iNqfDpcRiLm+G2m1PRNXCaeN47GlFhdVAlER3M5acTeoEPF2FBV80A4ZA3okYrSfh7r6RTgRtAX
   vBkqvvhg7B8vGuQE7EgGs3P+/wzgrj3lenmFbtbnh3gArNC2U+l36ZC0BFkF+ESEd5mnvp3uqbi
   dfmhpAldwGBB2S9qrK32E2ZUbzbHPeo9jXLHfbi02znDRIalZwR9CDkeHACAqRn5oIMgRUOkff8
   /nrXutVjdiFQMDxo2xALOHHavEOkHQ/aGLGnW9sGe3tefbQ6UvRxfuZDEMWzi6Hb2HDcrYtFhW8
   fqeHtxxMxTXc6A==;
Message-Instance:  m=1;
 h=sha256:
   /nBFbNQvCOIRiZ/U/T3IVI4mb9/DKPOONF9IIQ8oC5Y=:
   kxBTq6P0BY6WMq0Mlf3vvAJ/ORPB9EatO28MjR0h6zE=,
  sha512:
   p9U7NsSLZhCw/6bfNc9+BACzBB1CCi/syJNph+V/dIvMOEcZqTudtNUE9XM2bDcmn3HAGSrtSQXzdrzq5XhOiQ==:
   Q+q0KSeUjYFtxbpDtug6rmwwmV3UkyPCWqYUGgys1R8Q8GcfX4KpVse6uoZrIH82h4XbrR38a0TAsz1YV9/BlA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798731057; x=1799335857; i=markus.elfring@web.de;
	bh=rmVRYmDXvE/szj795GirWDxLa0MQMBtP2VGTN41wB7c=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=fwxa02f0/0wvehAbvnIP9fEep3+Dlfe3xDlN4ounvN+m5jY/GSXs2Oa2Q6SuVuqv
	 BcY1oQGvmrEvRPxTulUgWQU3jBm732CDu5AZFWNdufbMFt/olGTArc9BgcjVa10m/
	 uz0QlBEyDj+55sdeY8N3tVIs3XauizaDxsofW9xDghR5KjwoVin1Fji9T12rD2bvM
	 Tr8icT88lxIBLTZGFMLNhBrTk3MItp6vC3+WP5/jauNTU/unjYig1NQ214P8siDun
	 uLihoOQNbdImDXkNLaIqete3mKFPXkh5cD81twTXCm9dLt+m0sXNcKHt2Mi5bI9Pf
	 fee84rW+AAqqlro+FA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MDv9M-1xZLwz2Nmu-00GLqk; Thu, 31
 Dec 2026 16:30:57 +0100
Message-ID: <b36505b0-715c-4010-b993-a889d83021a1@web.de>
Date: Thu, 31 Dec 2026 16:30:53 +0100
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Junlin Li <junlin_0118@163.com>, linux-bluetooth@vger.kernel.org,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>
Cc: stable@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
References: <20261231121049.2952224-1-junlin_0118@163.com>
Subject: Re: [PATCH v2] Bluetooth: hci_sync: serialize req_status, req_result
 and req_rsp
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261231121049.2952224-1-junlin_0118@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:n5FXAz0Z+/096533c+1/cD15O1BzBv9jd508dMxpArJH+JnGCuP
 zomJGjlAC72CuUjYEbz/JiM7JA8X/gxoUM1y7I8zEteTS0q7/DMbFr4xsDAnxTq5yDYITAZ
 CSw8IYCh/X6lT5EUAgfItYFagQ8NXIBwwaqp4hyELRhxS2TtxR4bZFhu33TTlkHGb/osN83
 +H+DW0hgLmkAfL1Kr/JkA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:UZl0wWjagks=;136mQmpP348/JYphu4EHnMGxMJA
 QuzG1kSj7GaK+8d6hfzdMdamKhuCSIcllCTFja3KIi3zbM9Gla2783egy7/ftqPLRHLOgJc/L
 TOzoSN0MVZr1rsUWF5qagE1HoKdLr0Bjt1W0HubZA8SUqa4OX+Ky2t94MPNWPss/yxCIkWmaw
 SWdgP/7GpfYa7LtgpUjg5NxdzSO3eVFHfyyBg6H9/2vXJ8nOXCe/EMH1Rn/WtejvcRkt3q3hr
 fj8ALt9AykaC5EwBR3wDZK+pGw2zgVPy2Ng3gS0nOZ5zD6ctqwyL/LD7f2NgdLiIUPfw4LsrX
 7n5sLST7ub8ipJtJF/mDflKRx1xJ6YOfjSefCQsWXjsqcRMvA24jfaVEkISC+SNgJ9ReMSQlf
 onFs1jPo01OEhQeSiLVlDSLMVuBqFRYlt1xyvrWYHka4g+jbzXo9UkHfxQCw7W3Yy9kKfZVly
 8BOWliv5B3xieJBdn1rPWKwFr9XmowZ1jqA0f/99xQXUT6IIVxVxeg3+IxcPWWLfzgAnK1v7j
 6ZFpJSYcrBGNP5/whHuERqU4cSDpKmqbs2mTl77kaGgq9/FfqkstQP+dspiwPByWfx2sf+CpS
 VmREgSLuD8VYt6cpK/TIQzSSFhkE+yzrMBuQ0j5Dsnk6RF/qLd2LmO3aWFAduCCvQtJX0fNO5
 5x4k7C5I2yRnpXGcVTyFBRkuGaenBIB+QXPd0PAg7x/TSjnhLzB5WoJ76cShbMl7ezIHhgDnT
 imEDqyG3nDzIAzbgaAAUgOlsurX/0nuytxj4MUwLtUeOMo7VDNV4cAxFbFHZwuuTAFDA86IxH
 AsHdxyis5zXj3b6h71OlKb9S5bFqD1xaV40qk9+b8iIM6LidL3VQNaKjRDzFQ7jekejK9yBgH
 EMVm29aKxU6r/8TmyLFI+ViYzsE667zB67sv+LvDu0/nbxTnL4PwEfZNANgsOMk/mjKMu57jK
 bLE3b+zQcO8OftOtODpcyNXjuepG+kJycPFD4GUzHmAFOch2xIghQ2zSZDjifpieqJJkLCVa2
 TYihSFA0GMK2YlPWs7Xhj22ULyRo+sfAQZj1iF/ISCl1/6gX4pz5qLuD+MWCNydTlLdNdxHhH
 slQaSvsFiSsx8bji6CGYXXg1KC2ElaPqrAFfKUm8E4+6EsqZhVDzqqn696/an/b0rV6rywcco
 AXwaZ5aCg4nVKz3yNamD9MBOO3qWE+KiMQiz6VMv+i8UZE0JHRV1ouPFBYGP7ABGy5k/fR0Da
 2BLqEAytiAE0rOMCmK770cTAWSiRm5M4E/XSpKG8h/DBGgos/QK3W/cGLKQ0RqgqHdtlkkeLT
 Q/MJEAXBNLot1dYqoHHfXR/voY8kqPrG7W24ZBM2uPXv8DU974CnIVegZ9RSS28CCJfXyeZd+
 Sm06GAq7e/O6h3WGF7DpjkkEZuZfZiY0+liMOHdBsm/ljfm/IWoz7we9Pi7w/77c2mkagSHR1
 uW2F3LU8/uEsu1OCxdfilicJQQgO0ccplRLoD1Y4g1eQJzcXsUdMT/nusIL8ug1OBhtqMdibQ
 WYdaCbx5HwzeZPU9houLNuikLI6/7TN/HiH5aNIn426v5Uaz67TujxhorCRJaaE2iXKaHGQP1
 XxyipQQHSg+j6LKkYi72z7hZOARc4Dd51p96j8rQIYglq7uOUcvjAsfmn20PYAK/KwUiTkDla
 npdp3aufQa7E22oU5pCuFxM6ZBA7ggcPl/H9pptmLP5YrP2qPDFGqDhZVbg4LtpELf1saqABH
 F1zFgiIwDBHONen58bvm1dUSsO7gtITwN6mL0ZYrLbd9eV9LK8CAIfOKj24Oa7/dtD1F1P9hk
 3+fazqa4XWJ7EVQyu3ScKWoYFPiB1+Kzv/MgvnOdnOoooy38tZbWvPcgteLr07CrlSe/Rag+F
 BhVsglz4F0NsyhhBOUrIu32xu0cks/pLX5HLAls57KKr7soja5Ubl2TBLk4JakY+0v2nkeHVW
 om894a1MrsJ0y3kV6kjp2qr6nSno0nFyowP6eny73Mtn9+EAIuRUHSHGq07TOhHsxTG5uvtB1
 kH9ktlfP6C7ccvKIV+15T77cav1HXgzGYpEosyylLFIEfUMyOgpFaTuSrEU8wnIHDsTHXMhrg
 cCcS2GXuehnr6qGVYRwN7ARtM8kYWP0CG6LqGlrSD3iwfuaVn2aQaQrr/lCyQc3YiL4vJ49u1
 GTOfqeLPeidcQvfhRplOeh1eGMJ9K6LTGRgdZz7JLEr2VUY/10BJM2lR7D2dECJsdjgqCpCNI
 QMn1MYapo8GCcW1+2tcy8twLWc2DqPKMIfRJ7Np1yurlaQucgkBL+70faErgoQJYmnwniVLx/
 6AlvLHfXLESXDs0bwwk010wia5RwyidAYQVMiWv30AxCsJlu9vjGMi9R1VGyGxRhxbxzimMa1
 VnTJsty1eyETvCGqrz0npoyaCPQm9Gc0ydzbFU2IIhsJ/F3Lfr8wPetckI8TxqKen4HcqkHvP
 S2zDYsVYvsTI9ypmy155q5rE2nQdWWw3h66si6BZkPQ8WFPkBjYBkurRsKcgt5L9y5FnbqpZy
 mGlliBMfpCOcB7ZWwl+/QKkScRT7PA3g9Iy1MyBlMAcR9Qv0H2cu+L+OWH8Ax0JE85q7wrbxo
 u0tIJ9+u/CWBEYurK0F5zoAqQWHPY2/b0K8oe/3Il8BCHIGEwzQ1cj63nEoJ18zNCZsxVzfsx
 QWwThW1m/94vLHG9pqU/KRyejY6NOr6opF+1cfxKLKS83NJhdOgyQij0c/5OrQ858nEtBbdJh
 10coFXzQ4xtFaMJIakkr1BdY4pcCpL+H0XBA55YPSaW1Neh7ALEgWN6VxF/zYsteQWzgyu8WN
 ctcMc3AVkeD72FHfX5TivSUvIQs9Ieq6jvJMOplFc9iNS9U4VU/WiFYJJAzquGK9DHpaeyVuv
 pb9vsJpOJzQD/grEz+GnIo4VGS/QLY4iWpfb4BroUuGwwUDrgirBcrQvuxQAZ7oGsYZFeZEbM
 WHdo34EaR5YPtdovgynuE9GyfUcELMPd4W40umxtO76U0eUS1JUVRz04rvaoU7WXR3JGyf5c2
 djXcwDBjDz9s6VNBcwpqhpuQpQgZFw920L9dTAoQc8f2wKj2CsLfvrXbXq9mR0wkTTb4MgPzm
 Z1vKiqOk4c6DLMlG0dJVpfWv6a3ib8ttesocAY5oFTMlNo8qGAwp9VnZx5WsA3+iKVGN//uq/
 qpT15D4IfcBbfGg5iuwXtnn7zGC/2+v0lO7XmxjXLHmDoSzDSu9rkqkCnu/r6SDK/+Ur8yVXR
 hPNKfuSWb/X5iFyp580/tE7cUXnp2wDQ9WzspmFSEwOEPC8U9ee/9twyE/NfqidOGNvfsX9E1
 BD2f8HSIivihGzD9MPLANPUduqEtHK3vS8bAJzWqic1SFhJjXyK29RIqAiqI8pxOC/LGgG0KT
 KC/1riV4xTdfKTmBP9hlVRhx1T4b9RbeS1MJDC6ipSNybYfWXCksryiecqiU8r1vMtWbA87mb
 qu4/3wfMxhuT9l1TAGskR8s4BDqdDfuhf1Lu3UZXnozft+Mp84U/2T2w1Dspc0khmyLtDqew5
 OukRisc89YFytsoSdtK//hoxZckn9sfMhl/VZxAYAIPZezPGnRg6X6twGAzn5sszOXwkwvZN0
 XpcHrTkB2nJ4kckLCgC4ETuzSMJwFj5X9q6EQ8iBu4EswO6ey5UZ2lZHvawEf3D8H8q0sgdUD
 O/adjl3VxLoBVpDEgmJbZBmzpjlbpZ11wjj3nSpaI/Cne/uy3TnXutq83k0ZoaqpUp64YAALA
 WKYDbV7NfIBnd6+S4Rmwhauk//nbflcIjwZIrHmsKAuyrePUx9fTXyNCWpvquxYW+/hj6OcGz
 OKPBREypg/aCahbxRI74gwvlFWdpIgtJKMSllJl1ccHigYNXvBlGVHuk+3CttNAfTu/Bdpq1q
 e/ZRo6XpYymjffOU5XWn7u16QMJWQoeeL5syeRmi2P9op982XmGrt2puICiGBS/Vihg91zOj5
 z6VEGbbJxoqXKJoVluZN9rrG6pALLSXw3hgj1EBfE9mNklfYKKfKFrRddQulIg86+xojK9N8a
 Yz4siA2Gy/V/Lxnt9Y0m27rXvVNGJUAfGw9UG2ygvZ6W1D7uHxN42cgg31On0jXh2jn/7LxFT
 9C4ucrRZQBHTMcqtcLTl53yoFNN9H3fYQjMtqQfQ8Hf6C4k5zSXZBOhaVy3opuOeer+9zp+wo
 hoxgcgPhZh2zhoemgJyZn23pFZ6GjYjLSYJwHSQ9qvVylFgtNIrq9Es9yDGnGg+dhzT4fKdKw
 mTEzBzLv7lzZlHZWN7KQV6kIySH+C3Idm/AuByXKjqvQNRI92Pe7ymbWUnEPG0jrkPnLEmxlX
 KoOXiI8y0SrhQOiXsBYpeAmi6JF5rquZ6jEH89RPd39PHwBAyRTa/I0O3Wse0WVwmNpEka7ur
 HpydKwtF3a+jiauC9Ay0EqCArvqK/A+6mauT82OchlU2g+Kk21gU7GXdcjZICCOsHN8hY8R/7
 K8YK6guSTeUKQosRhsG/wjQ41NJkj6onU6hhufHk3IB5N2oIG86BFiyKficesukK3iZyYaRq/
 KvU7MIiAGq+rkP3iR73ZYkf1FCM/GkP9IwYSBmUd0FebKAqh75TerbC6X8gpirYBlV8CLgM39
 e2Dle6t+jPp38Q3WAjiTQwHEi7gElYU9CUBE+sTRZULugKElHMecwuVrAOTKapiufhxSIQAcX
 ycP+knS4WjUm6UjFIEkBXApVjxB8bl/DjLr/l73fV92+AOR80lQQWWW/ojVLhChyCOTbEa6Kg
 bRoMWz+PyfwREihkqtSKZEhbx0Ormi4qR/zoWOuYIDYSi8gyOWWH8pu6sOx6rbOcXW6Xy4Msg
 OcjRqaZXKgjRFX96DjdIEk05SMZegjBNraG7fKoTVZTIHTg+q9SUG4QGWZ3ZYSt7LJ+5tJccL
 oGTg5gkKjOMSAKPaEUClekxDyCDaNxIBw7eUQXe5hQR+lbVVnOtgwIkyx8yEmBd0Ud0o1LgCh
 T3N7pR7CpdUNC6J8EJPQ7mmWy/uWhqqKuBTe1QHMzS+eZXVpt2JJju1J9nBAdvV/+hfOl/s48
 bg6Nbtr5watGyJGIcbEsXF5sESfUaEHRD5gAV3HsS6LGh6xiv9AcMlzbm65TyPQuIKOjBZJJL
 qHE3bwYR0ErbZh+e5f56TdpxyKGsKxQif7p2sFbvmydfT3KXJiX9SELYQJ+Pzca3Si7zxvvFU
 E2B3Q/H9vgi+AqlwzYIjwMOY/oKbVblauBvv0eQpbBEyF4WI7ZvvUOwxUFLe5xOFB1ZIGUu2M
 VkU2XrQE4UIoNG0MmCyjD9Wb+i8OQ5W723RdAct8bnP6KZaElvnHXjQN2PqVc76YJ04NgA1Zk
 QkX+dhqKDCBpTRSczTGs9qwJbUqRYAC3d5CAACBxF2KYIdweDwV2ZHldBjp1BNjhcjUoJdRDl
 PFclnEdLDO6HlR2HvDcfcoiEh0lDCaBCuzhg3J6qtzvWQuZ2uhL2tcr9PAC5uFwFAmXGjJSpu
 eoWwGsh9lB64Wj10X2BvI8Zu9c7fD5NUtPfPb453/168CJLKUeaw8e3qGF2aGcYefWD2YAMmY
 yDH/8rYrJaQa0IE/5w1PbxXjz2agWWmop/5QK7aEbo/Ec3YLBA5U4wLw54OrhzDZObSE8kEhQ
 SnipnxDmQRYSh5TTJ7N9/8W/aUa2nCOCV9asX3ciV6azuCFgbIL5Srr+PdNRFtC4wILsnETnr
 7NHlBOS0L/10Nceu/q/c/ZqiMJfocafdwITgFgQ0AFCyBpqekGxjDcvNqg4QcwNP+DtL1xuEZ
 X7E/XC9HG+qGrNgVNqmvva+k7asf1Zy+N6rtAAFBJMwCtREz+uTC+l79UAvSyHEsVHOBO7Bu0
 /eLxhn4FIyZ/WwuOmVM76vCf3RjRKnJmsOfHx6G6qHffBCU4s2yIQjrWstfdp5p//qGo1Ysyy
 xXJC27t9t+5iGpnKB2te9TA4v87ZYih4aDeH7+nISmCZ2sPE44gJ25urVAZa19cOJ3v5qSEBS
 DJ/QCZpdC+KJz0jiyXEozldoMRnv4Z6lU7jhOIurFIexIX08waKyJ9eXoHT8x3r77lcvH4uhW
 K3/bPboRZADR3S9qY5sEIvEmwo9se5QQenn2ybtsiIYEvTR3Nb2w8P3J4UdsxDvyDQOcB0EzK
 BAv7v7h51KRROUWQh8gzkLws/MDfgfoyNzL/qeRJqdvdYjA8+50axQK+nSknBv3OElkIRjqU9
 mS9cjr6lVLHHBu1wFdRWQ0BJIjRyWWW0BSnMdM0w1K2J83ynQRf8C3nwRv7Y19dI8YpjMJYXF
 gbA2WfFKG+G3qm0ZitdJd8fN5DyZixE1EBPG6LnW/AewECDkffiRotRcXLD6malGjN3/rIqVp
 cUOQ8xSv8hmj6W9kZZjIZ7rkwIZqeeGoxOP/xt7aQc4HRQjlCIWDTtqro/9qKKfyFImhqalxs
 mdoZZ2wayv46i7RqEOFNq2BkKy6FDiwqvwQGb89fy8mSh5w1zsiD6wTtjJGWisCdP0r2n+SWB
 8wp68bQqqEG4powUOyeKeqUx5L9cRf0O4a+sOkgIZDsKJw7muWBZFUicGWnOdoBNMgjFipKqG
 rngFTEJaHoOuCKx0tZ01cLTtoxN9Ku6TywkeBzWX9Db8hS/g/P1qwsfYYLzdbq8FFGYArw6jb
 UtObS3G3Td87bM15G1CG1+Z967UDWJXtgqgmVO3CdaqNkpsa13yz7E5wtcyvBCboCVZOesa7C
 OoSQirCWc8ZF/6gh5ThDMShR5s7KuFfWZBuIy63xVJS/ft41Sr9j/g0sU9KD59mivQ+OvZRDk
 a4CBNk4Y3mE2zf+DbFnvDoPn0H8GLm6h72abnZfXAiaMy/qWEhvSxB5ygibCyUAlqJFbeJehG
 M49/V+3rx9MTg8q/TS2NTDQu2gNaSWyavoCc6nk/XEPPKwgD0Xi6uUaJZVv7CdMVJeEcJB+Zd
 lBtdhdbTUcmKsS4VjmhqBr/1oKADPceCOua8xZvMiHU60sQwZjesL6/3di/suATWp6vhRa2nI
 7Te4GpawF312FaVX5VP7woK0rn/oEV02PlUa8EeR8mpeU0scez9hQTxaBePGt/OnBSweEw+H7
 AXVaKP1+OdvGJBMlxKkrg0EhhOEWd9BPayqyZM9lQ73/fkuDw9S/8e6ZoF+aCD36/qyfBMkMB
 kRd9Vx8nlPNI5BaVTfxChejfDbREMEcvd8lRPWMtXr7NH6SkadPWuxEsrhj/OanfmiFk5j9yv
 m+zkYQ6Pd27E0UunXpfvQWidDiJZaiBkbRJnNEI79jeM5tQjMWzmNxw==

=E2=80=A6
> +++ b/net/bluetooth/hci_sync.c
=E2=80=A6
> @@ -702,14 +717,21 @@ void hci_cmd_sync_clear(struct hci_dev *hdev)
> =20
>  void hci_cmd_sync_cancel(struct hci_dev *hdev, int err)
>  {
=E2=80=A6
> +	spin_lock_irqsave(&hdev->req_wait_q.lock, flags);
> +	if (hdev->req_status =3D=3D HCI_REQ_PEND) {
>  		hdev->req_result =3D err;
>  		WRITE_ONCE(hdev->req_status, HCI_REQ_CANCELED);
> +		canceled =3D true;
> +	}
> +	spin_unlock_irqrestore(&hdev->req_wait_q.lock, flags);
=E2=80=A6

Would you become interested to apply a macro call like =E2=80=9Cscoped_gua=
rd(spinlock_irqsave, &hdev->req_wait_q.lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L642=
-L645

Regards,
Markus
